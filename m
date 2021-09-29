From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] saleae-logic-2: add desktop item
Date: Wed, 29 Sep 2021 22:08:01 +0000
Message-ID: <139447.rc718918641@nixpkgs.nixlore.dev>
In-Reply-To: <139447.patch.c4035d7234d3@nixpkgs.nixlore.dev>
References: <139447@nixpkgs.nixlore.dev> <139447.patch.c4035d7234d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139447#discussion_r718918641
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/saleae-logic-2/default.nix b/pkgs/development/tools/misc/saleae-logic-2/default.nix
> @@ -1,11 +1,22 @@
> [...]
>      sha256 = "0jclzd4s1r6h2p1r0vhmzz3jnwpp7d41g70lcamrsxidxrmm8d45";
>    };
> +  desktopItem = makeDesktopItem {
> +    name = name;
> +    exec = name;
> +    icon = appimageTools.extractType2 {
> +      inherit name src;
> +    } + "/usr/share/icons/hicolor/256x256/apps/Logic.png";

instead of this move the icon to `$out/share/pixmaps/Logic.png` in  `extraInstallCommands` and set the icon to `Logic`
