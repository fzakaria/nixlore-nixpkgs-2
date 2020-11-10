From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.xorg.libX11 doesn't compile
Date: Tue, 10 Nov 2020 06:08:35 +0000
Message-ID: <103195.c724479110@nixpkgs.nixlore.dev>
In-Reply-To: <103195@nixpkgs.nixlore.dev>
References: <103195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103195#issuecomment-724479110
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The diff between `pkgsStatic.xorg.libX11` and `pkgsCross.xorg.libX11` is much smaller:
```
15d14
<   -L/nix/store/7ds0nmrnjgj8wpzcvpdvwp1ajh01n8bn-glibc-2.32-static/lib
25c24
<   -plugin-opt=-fresolution=/run/user/1000/ccRw7oXq.res
---
>   -plugin-opt=-fresolution=/run/user/1000/ccAfnR5t.res
39d37
<   -L/nix/store/7ds0nmrnjgj8wpzcvpdvwp1ajh01n8bn-glibc-2.32-static/lib
50c48
<   /run/user/1000/cc2vFNJo.o
---
>   /run/user/1000/ccHovEbu.o
```
Somehow this `-L/nix/store/7ds0nmrnjgj8wpzcvpdvwp1ajh01n8bn-glibc-2.32-static/lib` is getting in there when it shouldn't be.

from `NIX_LDFLAGS_FOR_BUILD= -L/nix/store/7ds0nmrnjgj8wpzcvpdvwp1ajh01n8bn-glibc-2.32-static/lib`

If I put
```
    preBuild = ''
      unset NIX_LDFLAGS_FOR_BUILD
    '';
```
in the derivation of libX11 then it builds, but that feels totally horrible
