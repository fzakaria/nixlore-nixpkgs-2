From: "adamlwgriffiths" <adamlwgriffiths@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raylib: init at 3.5.0
Date: Thu, 17 Sep 2020 07:21:37 +0000
Message-ID: <98030.rc490025181@nixpkgs.nixlore.dev>
In-Reply-To: <98030.rc489369921@nixpkgs.nixlore.dev>
References: <98030@nixpkgs.nixlore.dev> <98030.rc489369921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98030#discussion_r490025181
X-GitHub-Login: adamlwgriffiths
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/raylib/default.nix b/pkgs/development/libraries/raylib/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    "-DUSE_EXTERNAL_GLFW=ON"
> +    "-DSHARED=ON"
> +  ] ++ lib.optional includeEverything "-DINCLUDE_EVERYTHING=ON";
> +
> +  # disable -Werror=format-security until new version (>3.0.0) is released with this fix
> +  # https://github.com/raysan5/raylib/pull/1305
> +  hardeningDisable = [ "format" ];
> +

Ok, so I can get this to work when patching the example binaries, but not the .so files themselves.
```
  postFixup = ''
    wrapProgram $out/../source/build/examples/audio_music_stream --prefix LD_LIBRARY_PATH : ${alsaLib}/lib
  '';
```
If I patch the .so files I get:
```
$ ./audio_music_stream 
./audio_music_stream: error while loading shared libraries: <snip>/out/lib/libraylib.so.301: invalid ELF header
```
I'm still confused as to why this is occuring to begin with. Surely Nix is aware it needs alsa, I've given it to the build process, but it's not in the LD_LIBRARY_PATH.
