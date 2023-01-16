From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Mon, 16 Jan 2023 21:25:26 +0000
Message-ID: <209870.rc1071586567@nixpkgs.nixlore.dev>
In-Reply-To: <209870.rc1071363902@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev> <209870.rc1071363902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#discussion_r1071586567
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/11/default.nix b/pkgs/development/compilers/gcc/11/default.nix
> @@ -96,8 +103,13 @@ stdenv.mkDerivation ({
> [...]
> -  outputs = [ "out" "man" "info" ] ++ lib.optional (!langJit) "lib";
> -  setOutputFlags = false;
> +  outputs = [ "out" "man" "info" ]
> +            ++ lib.optional (!langJit) "lib"
> +            ++ lib.optionals enableLibGccOutput [ "libgcc" ]
> +            ++ lib.optionals enableExternalBootstrap [ "checksum" ]
> +            # the plugins reference both $out and $lib, so we cannot put them in either
> +            ++ lib.optionals (enableExternalBootstrap && enablePlugin) [ "plugin" ];

I committed @SuperSandro2000's suggestion but unresolved this so others can weigh in on the `checksum` output.

I put the checksum `.o`-files in a separate output so they can be discarded after `gcc-stageCompare` has been run (or, for binary-distribution users, never downloaded in the first place).  That's really the only reason for the separate output, and it's a very minor one.  I run `nuke-refs` on everything that winds up in that output, so it doesn't affect the dependency graph.

Should I put the checksums in the `out` output?
