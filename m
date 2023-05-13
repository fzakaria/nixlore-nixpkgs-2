From: "SharzyL" <SharzyL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpsoffice: add pango as runtime dependencies
Date: Sat, 13 May 2023 14:27:23 +0000
Message-ID: <231607.rc1192992375@nixpkgs.nixlore.dev>
In-Reply-To: <231607.patch.4784bbfbd1fa@nixpkgs.nixlore.dev>
References: <231607@nixpkgs.nixlore.dev> <231607.patch.4784bbfbd1fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231607#discussion_r1192992375
X-GitHub-Login: SharzyL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/wpsoffice/default.nix b/pkgs/applications/office/wpsoffice/default.nix
> @@ -58,6 +59,7 @@ stdenv.mkDerivation rec {
>  
>    runtimeDependencies = [
>      cups.lib
> +    pango.out

use `(lib.getLib pango)` is a cleaner approach, and you may change `cups.lib` to this style by the way.
