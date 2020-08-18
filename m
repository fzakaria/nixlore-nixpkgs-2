From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: expose libc/c++ stdlib header at runtime
Date: Tue, 18 Aug 2020 06:09:36 +0000
Message-ID: <95733.rc471935756@nixpkgs.nixlore.dev>
In-Reply-To: <95733.patch.d3b46332818c@nixpkgs.nixlore.dev>
References: <95733@nixpkgs.nixlore.dev> <95733.patch.d3b46332818c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95733#discussion_r471935756
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/clang-tools/wrapper b/pkgs/development/tools/clang-tools/wrapper
> @@ -13,8 +13,19 @@ buildcpath() {
> [...]
> +  export CPATH=${CPATH}${CPATH:+':'}${nix_cpath}
> +
> +  if [[ -f "$NIX_CC/nix-support/cpath" ]]; then
> +    export CPATH=${CPATH}${CPATH:+':'}$(< "$NIX_CC/nix-support/cpath")
> +  fi
> +
> +  if [[ -f "$NIX_CC/nix-support/cxxpath" ]]; then
> +    export CPLUS_INCLUDE_PATH=${CPLUS_INCLUDE_PATH}${CPLUS_INCLUDE_PATH:+':'}$(< "$NIX_CC/nix-support/cxxpath")

If I am not mistaking this should also fix https://github.com/NixOS/nixpkgs/pull/73345#commitcomment-36463293
