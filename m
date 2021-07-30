From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jetbrains: Fix update.pl script for MPS and update
Date: Fri, 30 Jul 2021 13:00:50 +0000
Message-ID: <132043.rc679906565@nixpkgs.nixlore.dev>
In-Reply-To: <132043.rc679896099@nixpkgs.nixlore.dev>
References: <132043@nixpkgs.nixlore.dev> <132043.rc679896099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132043#discussion_r679906565
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/common.nix b/pkgs/applications/editors/jetbrains/common.nix
> @@ -52,7 +52,7 @@ with stdenv; lib.makeOverridable mkDerivation rec {
>        }
>  
>        interpreter=$(echo ${stdenv.glibc.out}/lib/ld-linux*.so.2)
> -      if [ "${stdenv.hostPlatform.system}" == "x86_64-linux" ]; then
> +      if [ "${stdenv.hostPlatform.system}" == "x86_64-linux" -a -e bin/fsnotifier64 ]; then

applied.
