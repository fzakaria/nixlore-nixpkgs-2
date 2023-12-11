From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Revive FreeBSD stdenv
Date: Mon, 11 Dec 2023 06:33:14 +0000
Message-ID: <254801.rc1421990775@nixpkgs.nixlore.dev>
In-Reply-To: <254801.patch.93c5a51d8a8f@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev> <254801.patch.93c5a51d8a8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801#discussion_r1421990775
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/builder.nix b/pkgs/development/compilers/gcc/common/builder.nix
> @@ -217,19 +217,21 @@ originalAttrs: (stdenv.mkDerivation (finalAttrs: originalAttrs // {
>      # Move runtime libraries to lib output.
>      moveToOutput "''${targetConfig+$targetConfig/}lib/lib*.so*" "''${!outputLib}"
>      moveToOutput "''${targetConfig+$targetConfig/}lib/lib*.la"  "''${!outputLib}"
> +    # libssp_nonshared.a is needed because it is referenced by libssp.la
> +    moveToOutput "''${targetConfig+$targetConfig/}lib/lib*.a"  "''${!outputLib}"

Seeking feedback on this diff - I was unable to get various things on freebsd to build under the pure bootstrap without it, but I can't help but wonder if there's something obviously wrong about it.
