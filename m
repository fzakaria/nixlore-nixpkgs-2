From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: 2.1.15 -> 2.1.60
Date: Thu, 06 Apr 2023 23:30:23 +0000
Message-ID: <221229.rc1160332823@nixpkgs.nixlore.dev>
In-Reply-To: <221229.patch.9ce0e05e0905@nixpkgs.nixlore.dev>
References: <221229@nixpkgs.nixlore.dev> <221229.patch.9ce0e05e0905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221229#discussion_r1160332823
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
> @@ -1,199 +1,264 @@
> [...]
>    '';
> 
> -  # now wrapPythonPrograms from postFixup will add both python and qt env variables
> -  dontWrapQtApps = true;
> +  postInstall = ''
> +    install -D -t $out/share/applications qt/bundle/lin/anki.desktop
> +    install -D -t $doc/share/doc/anki README* LICENSE*
> +    install -D -t $man/share/man/man1 qt/bundle/lin/anki.1

```suggestion
    installManPage qt/bundle/lin/anki.1
```
