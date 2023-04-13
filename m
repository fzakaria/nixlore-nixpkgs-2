From: "kchibisov" <kchibisov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Alacritty does not include glibc in rpath
Date: Thu, 13 Apr 2023 07:49:59 +0000
Message-ID: <219213.c1506509355@nixpkgs.nixlore.dev>
In-Reply-To: <219213@nixpkgs.nixlore.dev>
References: <219213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219213#issuecomment-1506509355
X-GitHub-Login: kchibisov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I've seen something like that with `cross`, but I haven't bother sending a fix upstream. What happens is that manual `--rpath` setting purges everything, so if you cross build it simply doesn't work the way alacritty's derivation is doing so.

What I was doing instead, is appending `path` for runtime deps in `postFixup` phase and enable default `patchelf` running.

That's an example of what I do **for other package** using the exact same dependencies as alacritty.

```
  postFixup = ''
    patchelf --add-rpath "${libGL}/lib" $out/bin/alacritty
  '';
```

Which makes it start when `nix copy` to other target.
