From: "kchibisov" <kchibisov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Alacritty does not include glibc in rpath
Date: Thu, 13 Apr 2023 22:37:09 +0000
Message-ID: <219213.c1507691822@nixpkgs.nixlore.dev>
In-Reply-To: <219213@nixpkgs.nixlore.dev>
References: <219213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219213#issuecomment-1507691822
X-GitHub-Login: kchibisov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But I think it's sort of expected given that you `purge` `rpath`, so you load from whatever you can find?

I might be not experienced here, but if you `cross` alacritty for `aarch64-linux` to `x86_64-linux`, it won't ever find a `libc`, `libgcc_s.so`  and similar. The only way to make it find is to allow `patchElf` and then, on a `fixup` phase, do
```
postFixup = ''
    patchelf --add-rpath "${libGL}/lib" $out/bin/alacritty
  '';
```

With all the libs alacritty wants. Be aware, it's `--add-rpath`, not `--set-rpath`, I don't even understand what is the motivation for `--set-rpath`, other derivation like `wezterm`(similar situation), are `adding` stuff, not `setting`.

>Initial report claims libc and libm are loaded from the wrong location. I don't believe it's true.

@blucoat  Could you `strace` alacritty in your setup? I think that should be enough to verify that, @trofi ?
