From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Fri, 19 Feb 2021 06:10:02 +0000
Message-ID: <105026.rc578951255@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#discussion_r578951255
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/perl/default.nix b/pkgs/development/interpreters/perl/default.nix
> @@ -41,7 +41,11 @@ let
>        ]
>        ++ optional stdenv.isSunOS ./ld-shared.patch
>        ++ optionals stdenv.isDarwin [ ./cpp-precomp.patch ./sw_vers.patch ]
> -      ++ optional crossCompiling ./MakeMaker-cross.patch;
> +      ++ optional crossCompiling ./MakeMaker-cross.patch
> +      # https://github.com/Perl/perl5/pull/17946/
> +      ++ optionals (stdenv.isDarwin && lib.versionAtLeast stdenv.hostPlatform.darwinMinVersion "11") [

This patch is no longer necessary in 5.32.1 (#110654), if you rebase on the latest staging.

You'll also get LLVM 11.1 from #110631, which fixes the lldb issue.

Soon (hopefully very) #113230 will also fix Go compilation.
