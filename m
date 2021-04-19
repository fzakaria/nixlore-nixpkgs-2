From: "anka-213" <anka-213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koka: init at 2.1.1
Date: Mon, 19 Apr 2021 10:13:56 +0000
Message-ID: <117447.rc615720116@nixpkgs.nixlore.dev>
In-Reply-To: <117447.patch.87070c714369@nixpkgs.nixlore.dev>
References: <117447@nixpkgs.nixlore.dev> <117447.patch.87070c714369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117447#discussion_r615720116
X-GitHub-Login: anka-213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10590,6 +10590,8 @@ in
>  
>    knightos-z80e = callPackage ../development/tools/knightos/z80e { };
>  
> +  koka = haskellPackages.callPackage ../development/compilers/koka { };

We should probably change this to:
```
  koka = haskell.lib.justStaticExecutables (haskellPackages.callPackage ../development/compilers/koka { });
```
so
1. We don't needlessly include all the haskell library dependencies in the closure
and
2. Users don't get a bunch of "conflicting packages" errors when trying to install it on MacOS.
```
error: packages '/nix/store/someProgram/lib/links/libgmpxx.4.dylib' and '/nix/store/someOtherProgram/lib/links/libgmpxx.4.dylib' have the same priority 5; use 'nix-env --set-flag priority NUMBER INSTALLED_PKGNAME' to change the priority of one of the conflicting packages (0 being the highest priority)
```
