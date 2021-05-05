From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cartopy: 0.18.0 -> 0.19.0.post1
Date: Wed, 05 May 2021 14:04:36 +0000
Message-ID: <121782.rc626596471@nixpkgs.nixlore.dev>
In-Reply-To: <121782.rc626589576@nixpkgs.nixlore.dev>
References: <121782@nixpkgs.nixlore.dev> <121782.rc626589576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121782#discussion_r626596471
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cartopy/default.nix b/pkgs/development/python-modules/cartopy/default.nix
> @@ -46,6 +38,9 @@ buildPythonPackage rec {
>    disabledTests = [
>      "test_nightshade_image"
>      "background_img"
> +
> +    # Tries to create '/homeless-shelter'
> +    "test_gridliner_labels_bbox_style"

Actually, even with with that the test fails because it tries to access a internet resource.

I’ll just remove the inadequate comment and keep the test disabled.
