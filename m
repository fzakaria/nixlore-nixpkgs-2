From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [staging] gfortran: default to same gcc version as stdenv
Date: Mon, 11 Apr 2022 09:40:13 +0000
Message-ID: <148539.rc847136750@nixpkgs.nixlore.dev>
In-Reply-To: <148539.patch.e840e1c9b256@nixpkgs.nixlore.dev>
References: <148539@nixpkgs.nixlore.dev> <148539.patch.e840e1c9b256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148539#discussion_r847136750
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mpich/default.nix b/pkgs/development/libraries/mpich/default.nix
> @@ -22,6 +22,8 @@ stdenv.mkDerivation  rec {
>      "--enable-shared"
>      "--enable-sharedlib"
>      "--with-pm=${withPm}"
> +    "FFLAGS=-fallow-argument-mismatch" # https://github.com/pmodels/mpich/issues/4300

It is possible that this is already obsolete with the next version of mpich (which has just been released in the past week).
