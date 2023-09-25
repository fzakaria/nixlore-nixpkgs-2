From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnucash: 5.3 -> 5.4
Date: Mon, 25 Sep 2023 11:24:47 +0000
Message-ID: <257227.rc1335750969@nixpkgs.nixlore.dev>
In-Reply-To: <257227.patch.1ff75ec5120a@nixpkgs.nixlore.dev>
References: <257227@nixpkgs.nixlore.dev> <257227.patch.1ff75ec5120a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257227#discussion_r1335750969
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/gnucash/default.nix b/pkgs/applications/office/gnucash/default.nix
> @@ -74,8 +75,12 @@ stdenv.mkDerivation rec {
> [...]
>      # this patch makes gnucash exec the Finance::Quote wrapper directly
>      ./0004-exec-fq-wrapper.patch
> -    # this patch removes the online_wiggle GncQuotes test
> -    ./0005-remove-gncquotes-online-wiggle.patch
> +    # this patch fixes a test that fails due to a type error
> +    (fetchpatch {
> +      name = "0005-utest-gnc-pricedb-fix.patch";
> +      url = "https://github.com/Gnucash/gnucash/pull/1784.patch";

I remember vaguely that such URLs are not reliable, because they c an change their contents at will.
It's better to  use the  long hash commit format:

https://github.com/Gnucash/gnucash/commit/0bd556c581ac462ca41b3cb533323fc3587051e1.patch
