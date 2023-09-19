From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kikit and kicad package set
Date: Tue, 19 Sep 2023 08:01:18 +0000
Message-ID: <249464.rc1329728736@nixpkgs.nixlore.dev>
In-Reply-To: <249464.rc1313447398@nixpkgs.nixlore.dev>
References: <249464@nixpkgs.nixlore.dev> <249464.rc1313447398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249464#discussion_r1329728736
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/base.nix b/pkgs/applications/science/electronics/kicad/base.nix
> @@ -69,6 +69,7 @@ stdenv.mkDerivation rec {
>    patches = [
>      # upstream issue 12941 (attempted to upstream, but appreciably unacceptable)
>      ./writable.patch
> +    ./runtime_stock_data_path.patch

> please leave a breadcrumb comment indicating this is for KiKit

@evils, this is not exclusively for KiKit. It's for any kicad addon installable via PCM.

> is there a sensible change that could be made to KiCad to make this patch unnecessary?

We believe so, yes! Please see https://gitlab.com/kicad/code/kicad/-/issues/15687 upstream (which we've also linked to in our code).
