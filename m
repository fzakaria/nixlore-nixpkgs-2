From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quark-goldleaf: init at 1.0.0
Date: Wed, 30 Aug 2023 07:58:18 +0000
Message-ID: <251015.rc1309849713@nixpkgs.nixlore.dev>
In-Reply-To: <251015.r1602089626@nixpkgs.nixlore.dev>
References: <251015@nixpkgs.nixlore.dev> <251015.r1602089626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251015#discussion_r1309849713
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/quark-goldleaf/default.nix b/pkgs/applications/misc/quark-goldleaf/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +    (makeDesktopItem {
> +      name = "quark-goldleaf";
> +      desktopName = "Quark";
> +      comment = description;
> +      exec = "quark-goldleaf";
> +      icon = "quark-goldleaf";
> +      terminal = false;
> +      categories = [ "Utility" "Game" "FileTransfer" ];

This should likely just be one category, or finding a method to choose one primary category.
```
/nix/store/d38gwxksw7jd7fs379y7la9sigda964d-quark-goldleaf.desktop/share/applications/quark-goldleaf.desktop: hint: value "Utility;Game;FileTransfer" for key "Categories" in group "Desktop Entry" contains more than one main category; application might appear more than once in the application menu
/nix/store/d38gwxksw7jd7fs379y7la9sigda964d-quark-goldleaf.desktop/share/applications/quark-goldleaf.desktop: hint: value item "FileTransfer" in key "Categories" in group "Desktop Entry" can be extended with another category among the following categories: Network
```
