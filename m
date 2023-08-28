From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kikit and kicad package set
Date: Mon, 28 Aug 2023 05:29:55 +0000
Message-ID: <249464.rc1306925256@nixpkgs.nixlore.dev>
In-Reply-To: <249464.rc1305960275@nixpkgs.nixlore.dev>
References: <249464@nixpkgs.nixlore.dev> <249464.rc1305960275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249464#discussion_r1306925256
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/default.nix b/pkgs/applications/science/electronics/kicad/default.nix
> @@ -11,13 +13,16 @@
> [...]
>  
>  , pname ? "kicad"
>  , stable ? true
>  , withNgspice ? !stdenv.isDarwin
>  , libngspice
>  , withScripting ? true
>  , python3
> +, thirdPartyPackages ? [ ]

We actually chose the phrase "third party" intentionally. It seems to be a term from kicad that refers to "footprints", "plugins", "resources", or "symbols". Kicad's Plugin and Content Manager (PCM) installs stuff to `~/.local/share/kicad/7.0/3rdparty/`, and the environment variable to configure that location is `KICAD7_3RD_PARTY`.
