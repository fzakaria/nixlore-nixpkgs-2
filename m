From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] writefreely: refactor, nixos/writefreely: init
Date: Fri, 12 Aug 2022 00:16:04 +0000
Message-ID: <185738.rc944029380@nixpkgs.nixlore.dev>
In-Reply-To: <185738.patch.d5fe6a062cb8@nixpkgs.nixlore.dev>
References: <185738@nixpkgs.nixlore.dev> <185738.patch.d5fe6a062cb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185738#discussion_r944029380
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/writefreely/default.nix b/pkgs/applications/misc/writefreely/default.nix
> @@ -13,12 +13,37 @@ buildGoModule rec {
>  
>    vendorSha256 = "sha256-CBPvtc3K9hr1oEmC+yUe3kPSWx20k6eMRqoxsf3NfCE=";
>  
> +  writefreely-assets = stdenv.mkDerivation {

It would be great to put it in `passthru` so we can do `writefreely.writefreely-assets` and you can still refer to it in this drv.
