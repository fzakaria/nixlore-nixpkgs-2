From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support: Add fetchpijul function.
Date: Thu, 13 Jul 2023 01:56:59 +0000
Message-ID: <240808.rc1261889773@nixpkgs.nixlore.dev>
In-Reply-To: <240808.rc1248335350@nixpkgs.nixlore.dev>
References: <240808@nixpkgs.nixlore.dev> <240808.rc1248335350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240808#discussion_r1261889773
X-GitHub-Login: eclairevoyant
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

Please add a comment regarding why `leaveDotPijul` isn't possible at the moment to help clarify for any other reviewers.
