From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pillow: pull zlib-1.3 fix pending upstream inclusion
Date: Sun, 20 Aug 2023 17:32:55 +0000
Message-ID: <250252.rc1299412196@nixpkgs.nixlore.dev>
In-Reply-To: <250252.rc1299403699@nixpkgs.nixlore.dev>
References: <250252@nixpkgs.nixlore.dev> <250252.rc1299403699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250252#discussion_r1299412196
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pillow/default.nix b/pkgs/development/python-modules/pillow/default.nix
> @@ -24,6 +24,16 @@ import ./generic.nix (rec {
>      hash = "sha256-nIK1s+BDx68NlXktDSDM9o9hof7Gs1MOcYtohCJyc5Y=";
>    };
>  
> +  patches = [
> +    # Pull in zlib-1.3 fix pending upstream inclusion
> +    #   https://github.com/python-pillow/Pillow/pull/7344
> +    (fetchpatch {
> +      name = "zlip-1.3.patch";

Good catch! Renamed to `name = "zlib-1.3.patch";`.
