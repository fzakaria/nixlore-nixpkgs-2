From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frei0r-plugins: 1.6.1 -> 1.7.0
Date: Wed, 01 Sep 2021 20:48:56 +0000
Message-ID: <136395.rc700563307@nixpkgs.nixlore.dev>
In-Reply-To: <136395.patch.ebda1da2cf4d@nixpkgs.nixlore.dev>
References: <136395@nixpkgs.nixlore.dev> <136395.patch.ebda1da2cf4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136395#discussion_r700563307
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/frei0r/default.nix b/pkgs/development/libraries/frei0r/default.nix
> @@ -1,16 +1,26 @@
> [...]
> -  nativeBuildInputs = [ autoconf pkg-config ];
> -  buildInputs = [ cairo opencv ];
> +  # A PR to add support for OpenCV 4 was merged in May 2020. This
> +  # patch can be removed when a release beyond 1.7.0 is issued.
> +  patches = [
> +    (fetchpatch {
> +      name = "OpenCV4_Support";
> +      url = "https://patch-diff.githubusercontent.com/raw/dyne/frei0r/pull/101.patch";

I think we'd generally prefer a reference to the merge commit (https://github.com/dyne/frei0r/commit/c0c8eed79fc8abe6c9881a53d7391efb526a3064.patch) because it's trivially checkable that this commit has made it into master, and it's also better to have a reference to the commit id than the PR id, because PRs are in theory mutable.
