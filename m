From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] srb2, srb2kart: refactor
Date: Sun, 21 Aug 2022 03:12:06 +0000
Message-ID: <187320.rc950779811@nixpkgs.nixlore.dev>
In-Reply-To: <187320.patch.b8542bf7beb3@nixpkgs.nixlore.dev>
References: <187320@nixpkgs.nixlore.dev> <187320.patch.b8542bf7beb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187320#discussion_r950779811
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/srb2/default.nix b/pkgs/games/srb2/default.nix
> @@ -13,29 +13,76 @@
> [...]
> +    };
> +  };
> +  mazmazzAssets = stdenv.mkDerivation rec {
> +    pname = "${mainName}-mazmazz-data";
> +    version = mVersion;
> +    nativeBuildInputs = [ p7zip ];
> +    buildInputs = [ p7zip ];
> +    srcs = [ mAssets.main mAssets.optional ];

```suggestion
```
This is unused if unpackPhase is bein overwritten.
