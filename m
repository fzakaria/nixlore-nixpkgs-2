From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jquake: init at 1.6.1
Date: Mon, 14 Jun 2021 15:03:27 +0000
Message-ID: <126842.rc651031543@nixpkgs.nixlore.dev>
In-Reply-To: <126842.patch.9aa967338779@nixpkgs.nixlore.dev>
References: <126842@nixpkgs.nixlore.dev> <126842.patch.9aa967338779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126842#discussion_r651031543
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/jquake/default.nix b/pkgs/applications/misc/jquake/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +
> +    mkdir -p $out/share/licenses
> +    mv LICENSE* $out/share/licenses
> +
> +    runHook postInstall
> +  '';
> +
> +  desktopItems = [ desktopFile ];

```suggestion
  desktopItems = [
    (makeDesktopItem {
      name = "JQuake";
      desktopName = "JQuake";
      exec = "JQuake";
      comment = "Real-time earthquake map of Japan";
    })
  ];
```
