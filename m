From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.moto: 1.3.14 -> 1.3.16
Date: Mon, 04 Jan 2021 09:50:10 +0000
Message-ID: <107838.rc551212353@nixpkgs.nixlore.dev>
In-Reply-To: <107838.patch.396fbd0302b6@nixpkgs.nixlore.dev>
References: <107838@nixpkgs.nixlore.dev> <107838.patch.396fbd0302b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107838#discussion_r551212353
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/moto/default.nix b/pkgs/development/python-modules/moto/default.nix
> @@ -28,30 +27,31 @@
> [...]
> -    # loosen idna upper limit
>      (fetchpatch {
> -      url = "https://github.com/spulec/moto/commit/649b497f71cce95a6474a3ff6f3c9c3339efb68f.patch";
> -      sha256 = "03qdybzlskgbdadmlcg6ayxfp821b5iaa8q2542cwkcq7msqbbqc";
> +      # Remove dependence on boto. The boto library  (long ago superseded by boto3)
> +      # has not had an official release in over two years or even a commit in the
> +      # last 18 months.
> +      url = "https://github.com/spulec/moto/pull/3503.patch";

fetch https://github.com/spulec/moto/commit/ae85c539fd57034c4d5cfd0f95af41ff19862dd1.patch instead of a pull patch
