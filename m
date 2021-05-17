From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aplpy: fix with latest matplotlib
Date: Mon, 17 May 2021 19:00:31 +0000
Message-ID: <123379.rc633788901@nixpkgs.nixlore.dev>
In-Reply-To: <123379.patch.fd47f56b1da7@nixpkgs.nixlore.dev>
References: <123379@nixpkgs.nixlore.dev> <123379.patch.fd47f56b1da7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123379#discussion_r633788901
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aplpy/default.nix b/pkgs/development/python-modules/aplpy/default.nix
> @@ -27,13 +27,24 @@ buildPythonPackage rec {
> [...]
> +    # Fix for matplotlib >= 3.4 (https://github.com/aplpy/aplpy/pull/466)
> +    # Note: because of a security thing, github will refuse to serve this patch from the
> +    # "normal" location
> +    # (https://github.com/aplpy/aplpy/commit/56c1cc694fdea69e7da8506d3212c4495adb0ca5.patch)
> +    # due to the fact that it contains the PDF magic bytes, but it will serve it from
> +    # this githubusercontent domain.
> +    (fetchpatch {
> +      url = "https://patch-diff.githubusercontent.com/raw/aplpy/aplpy/pull/466.patch";

Could you point at the actual commit id underneath this url? Otherwise the contents could change if you're asked to force-push before it gets merged.
