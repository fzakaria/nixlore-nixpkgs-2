From: "alexshpilkin" <alexshpilkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cmake: add check-pc-files hook to check broken pc files
Date: Wed, 11 May 2022 06:52:15 +0000
Message-ID: <172347.rc869932122@nixpkgs.nixlore.dev>
In-Reply-To: <172347.rc869750623@nixpkgs.nixlore.dev>
References: <172347@nixpkgs.nixlore.dev> <172347.rc869750623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172347#discussion_r869932122
X-GitHub-Login: alexshpilkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/cmake/check-pc-files.sh b/pkgs/development/tools/build-managers/cmake/check-pc-files.sh
> @@ -0,0 +1,13 @@
> +pcfileCheckPhase() {
> +    for file in $(find ''${!outputDev} -iname "*.pc" -print); do
> +      local grepout=$(grep --line-number '}//' $file || true)

This is more of a heuristic than anything, but the problematic values are usually of the form `${prefix}//nix/store/...`, generated from `${prefix}/@CMAKE_INSTALL_...@` in the source tree, or the same with `exec_prefix`. Looking for just the double slashes doesn’t work because pkg-config files occasionally contain URLs, but `[^:]//` would probably work—or, on the stricter side, `prefix}//nix/store/`.
