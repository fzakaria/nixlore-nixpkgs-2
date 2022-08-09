From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] writefreely: refactor, nixos/writefreely: init
Date: Tue, 09 Aug 2022 20:42:49 +0000
Message-ID: <185738.rc941784788@nixpkgs.nixlore.dev>
In-Reply-To: <185738.rc941784637@nixpkgs.nixlore.dev>
References: <185738@nixpkgs.nixlore.dev> <185738.rc941784637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185738#discussion_r941784788
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/writefreely/default.nix b/pkgs/applications/misc/writefreely/default.nix
> @@ -13,10 +13,19 @@ buildGoModule rec {
> [...]
>    vendorSha256 = "sha256-CBPvtc3K9hr1oEmC+yUe3kPSWx20k6eMRqoxsf3NfCE=";
>  
> -  nativeBuildInputs = [ go-bindata ];
> +  nativeBuildInputs = [ go-bindata lessc ];
>  
>    preBuild = ''
>      make assets
> +    export NODE_PATH=${nodePackages.less-plugin-clean-css}/lib/node_modules

(even if it has some trivial phases.)
