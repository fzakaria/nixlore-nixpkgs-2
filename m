From: "nrabulinski" <nrabulinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support: Add fetchpijul function.
Date: Sat, 01 Jul 2023 11:22:34 +0000
Message-ID: <240808.rc1248776812@nixpkgs.nixlore.dev>
In-Reply-To: <240808.rc1248335350@nixpkgs.nixlore.dev>
References: <240808@nixpkgs.nixlore.dev> <240808.rc1248335350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240808#discussion_r1248776812
X-GitHub-Login: nrabulinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchpijul/builder.sh b/pkgs/build-support/fetchpijul/builder.sh
> @@ -0,0 +1,10 @@
> [...]
> +
> +pijul clone \
> +  ${change:+--change "$change"} \
> +  ${state:+--state "$state"} \
> +  --channel "$channel" \
> +  "$url" "$out"
> +
> +rm -rf "$out/.pijul"

`.pijul` contains the repository metadata etc which on top of containing timestamps and whatnot also contains the order in which the patches were applied which isn't necessarily consistent. Everything else is just what the user has in the repository which shouldn't need fixing
