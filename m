From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raylib: init at 3.5.0
Date: Thu, 17 Sep 2020 07:39:49 +0000
Message-ID: <98030.c694046243@nixpkgs.nixlore.dev>
In-Reply-To: <98030@nixpkgs.nixlore.dev>
References: <98030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98030#issuecomment-694046243
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First things first, you prolly want to make `alsaLib` and `libpulseaudio` optional inputs to support non-Linux systems and Linux systems that, for example, don't want PulseAudio installed in any way. Enabling them by default should be fine though. E.g.

```nix
{ stdenv
# …
, alsaSupport ? stdenv.hostPlatform.isLinux
, alsaLib
, pulseSupport ? stdenv.hostPlatform.isLinux
, libpulseaudio
# …
}:

stdenv.mkDerivation rec {
  # …
  buildInputs = [
    # …
  ]
  ++ lib.optional alsaSupport alsaLib
  ++ lib.optional pulseSupport libpulseaudio;
  # …
}
```

---

> I've got alsaLib listed as a buildInput, I would've thought that would provide it at run-time.
> I'll keep looking through the docs to see what I've misunderstood.

> I'm still confused as to why this is occuring to begin with. Surely Nix is aware it needs alsa, I've given it to the build process, but it's not in the LD_LIBRARY_PATH.

A dependency in `buildInputs` will be installed at runtime, there is no promise though that code will always be able to find it. Nix automagically fixes declared ELF dependencies on libraries during compilation - you can view these for example by running `ldd` on a binary / library. These are *always required*, and the dynamic loader will immediately abort if any of those listed dependencies cannot be found.

![grafik](https://user-images.githubusercontent.com/23431373/93299995-4d5a4b00-f7f6-11ea-9c66-530a48b62d23.png)

But that's not the only way a library can be loaded, and it's not always the preferred method. Presumably in the case of raylib (assuming both ALSA and PulseAudio are used at buildtime for their headers), the audio dependencies are just *"enabled"*, not *"required"*. This means that the code *could* use PulseAudio if it's available at runtime, but if it cannot be found then execution can continue and it may, for example, gracefully fall back to trying ALSA next, or continue without any audio. If these dependencies were handled via declared ELF dependencies, then execution would abort immediately the moment those libraries cannot be located. So such loading mechanisms require additional investigation and wrapping to function correctly.

There are multiple ways to resolve this. Generally, polluting `LD_LIBRARY_PATH` can lead to more complicated looking problems w/r/t dynamically loading other libraries / programs further down the line.

~~I think you could use `patchelf` or another mechanism to add `alsaLib` and `libpulseaudio` to `raylib`'s rpath if support for them has been enabled, then those libraries should be discoverable by the dynamic linker.~~

`patchelf --add-needed` looks like the better way to go.

```nix
{
preFixup = if (stdenv.hostPlatform.isLinux && (alsaSupport || pulseSupport)) then ''
  ${lib.optionalString alsaSupport "patchelf --add-needed ${alsaLib}/lib/libasound.so $out/lib/libraylib.so"}
  ${lib.optionalString pulseSupport "patchelf --add-needed ${libpulseaudio}/lib/libpulse.so $out/lib/libraylib.so"}
'' else ""; # or a section for stdenv.hostPlatform.isDarwin w/ install_name_tool if needed
}
```

This can prolly be made to look prettier ofc and I didn't test this, stuck bisecting another PR's regressions rn sorry. Hope this more detailed explanation helps you understand the gist of the problem!
