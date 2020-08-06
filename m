From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ledger: fix build on darwin
Date: Thu, 06 Aug 2020 04:23:23 +0000
Message-ID: <94766.rc466137382@nixpkgs.nixlore.dev>
In-Reply-To: <94766.patch.744d43f8ef10@nixpkgs.nixlore.dev>
References: <94766@nixpkgs.nixlore.dev> <94766.patch.744d43f8ef10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94766#discussion_r466137382
X-GitHub-Login: purcell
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

Is this comment correct? That PR has already landed in `master`, and I believe the `ledger` build failure I was seeing was with the latest `master`.
