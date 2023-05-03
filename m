From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnucash: 4.12 -> 5.1
Date: Wed, 03 May 2023 13:53:35 +0000
Message-ID: <229638.rc1183721741@nixpkgs.nixlore.dev>
In-Reply-To: <229638.patch.c55837d0e6ef@nixpkgs.nixlore.dev>
References: <229638@nixpkgs.nixlore.dev> <229638.patch.c55837d0e6ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229638#discussion_r1183721741
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/gnucash/default.nix b/pkgs/applications/office/gnucash/default.nix
> @@ -119,11 +92,10 @@ stdenv.mkDerivation rec {
>    # and error based on failing tests.
>    doCheck = true;
>    preCheck = ''
> -    make \
> +    make --jobs=$NIX_BUILD_CORES \

This should be filtered according to the value of `enableParallelBuilding`; something like `lib.optionalString`
