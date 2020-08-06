From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ledger: fix build on darwin
Date: Thu, 06 Aug 2020 04:45:05 +0000
Message-ID: <94766.rc466142944@nixpkgs.nixlore.dev>
In-Reply-To: <94766.rc466137382@nixpkgs.nixlore.dev>
References: <94766@nixpkgs.nixlore.dev> <94766.rc466137382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94766#discussion_r466142944
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/ledger/default.nix b/pkgs/applications/office/ledger/default.nix
> @@ -27,6 +27,10 @@ stdenv.mkDerivation rec {
>      "-DCMAKE_INSTALL_LIBDIR=lib"
>      "-DBUILD_DOCS:BOOL=ON"
>      (lib.optionalString usePython "-DUSE_PYTHON=true")
> +  ] ++ lib.optionals (usePython && stdenv.isDarwin) [
> +    # Fix python lookup on Darwin. Not necessary after
> +    # https://github.com/NixOS/nixpkgs/pull/94090 lands in master

it was reverted in https://github.com/NixOS/nixpkgs/commit/22f82fc8caa6d65e20324c237940e3a668d312e9, the offending line is still there: https://github.com/NixOS/nixpkgs/blob/e31a4679d502cb4ea07236eca8faba1ce1dc67b9/pkgs/development/tools/build-managers/cmake/setup-hook.sh#L51
I thought it landed into `staging`, but doesn't seem to be there cc: @matthewbauer
