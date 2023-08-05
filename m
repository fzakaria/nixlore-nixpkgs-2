From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chicken: enable cross-compilation
Date: Sat, 05 Aug 2023 09:41:48 +0000
Message-ID: <245420.rc1285010021@nixpkgs.nixlore.dev>
In-Reply-To: <245420.rc1283740868@nixpkgs.nixlore.dev>
References: <245420@nixpkgs.nixlore.dev> <245420.rc1283740868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245420#discussion_r1285010021
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/chicken/5/eggDerivation.nix b/pkgs/development/compilers/chicken/5/eggDerivation.nix
> @@ -17,14 +17,16 @@ in
> [...]
> +  strictDeps = true;
> +
>    CSC_OPTIONS = lib.concatStringsSep " " cscOptions;
>  
>    buildPhase = ''
>      runHook preBuild
> -    chicken-install -cached -no-install ${lib.escapeShellArgs chickenInstallFlags}
> +    chicken-install -cached -no-install -host ${lib.escapeShellArgs chickenInstallFlags}

Some reference documentation:

https://wiki.call-cc.org/man/5/Cross%20development

https://manpages.debian.org/testing/chicken-bin/chicken-install.1.en.html

Unlike some simpler programs, chicken can be made aware of cross compilation and therefore introduces some terminology for it. This gets a bit confusing when combined with nix's cross compilation capabilities.

>  but use stdenv.cc ... which will produce binaries for hostPlatform, not targetPlatform

I think this is wrong. Keep in mind, that we allow cross compilation with the package prefix `pkgsCross` and this sets the `$CC` to the target compiler. The setting of `TARGET_C_COMPILER` in the chicken derivation is that the binaries can be made aware of the full compiler path, which eliminates the need of the wrapper, which can come in handy in a later PR.

So when `chicken-install` normally runs it will try to compile the egg for both, what it thinks is the host and the target. This does not play correctly with the stdenv that is being set and therefore we only build the "host" variant, which is in fact the target variant. You can check this by looking at the architecture of a cross built egg. Also without setting this flag, the build fails.

I found this only to be an implementation detail but if you want I can add some comments about this in an upcoming PR.
