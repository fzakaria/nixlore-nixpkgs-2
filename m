From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hmcl: init at 3.5.3.223
Date: Sun, 02 Oct 2022 20:26:19 +0000
Message-ID: <194081.rc985291956@nixpkgs.nixlore.dev>
In-Reply-To: <194081.r1127688586@nixpkgs.nixlore.dev>
References: <194081@nixpkgs.nixlore.dev> <194081.r1127688586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194081#discussion_r985291956
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/hmcl/default.nix b/pkgs/games/hmcl/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    exec = "hmcl";
> +    icon = "hmcl";
> +    comment = "A Minecraft Launcher which is multi-functional, cross-platform and popular";
> +    desktopName = "HMCL";
> +    categories = [ "Game" ];
> +  };
> +
> +  desktopItems = [ desktopItem ];

```suggestion
  desktopItems = lib.toList (makeDesktopItem {
    name = "hmcl";
    exec = "hmcl";
    icon = "hmcl";
    comment = "A Minecraft Launcher which is multi-functional, cross-platform and popular";
    desktopName = "HMCL";
    categories = [ "Game" ];
  });
  ```
