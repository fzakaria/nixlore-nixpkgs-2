From: "inclyc" <inclyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixd: init at 1.0.0
Date: Fri, 16 Jun 2023 02:59:41 +0000
Message-ID: <236675.c1594020360@nixpkgs.nixlore.dev>
In-Reply-To: <236675@nixpkgs.nixlore.dev>
References: <236675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236675#issuecomment-1594020360
X-GitHub-Login: inclyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > 2. Is there a full featured libc++ library for C++ 20 support on x86_64-darwin machines?
>
> @inclyc I was able to compile nix on aarch64-darwin using this change:
>
> ```diff
> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> index 0ec85de2ffd..5251cc0324f 100644
> --- a/pkgs/top-level/all-packages.nix
> +++ b/pkgs/top-level/all-packages.nix
> @@ -17799,6 +17799,7 @@ with pkgs;
>    nil = callPackage ../development/tools/language-servers/nil { };
>  
>    nixd = callPackage ../development/tools/language-servers/nixd {
> +    stdenv = llvmPackages_16.stdenv;
>      llvmPackages = llvmPackages_16;
>      nix = nixVersions.nix_2_16;
>    };
> ```
>
> But the test failed:
>
> ```
> [29/31] Linking target nix-ast-dump
> [30/31] Linking target lib/nixd/test-server
> [31/31] Linking target nixd
> @nix { "action": "setPhase", "phase": "checkPhase" }
> running tests
> ninja: no work to do.
> ninja: Entering directory `/private/tmp/nix-build-nixd-1.0.0.drv-0/source/build'
> ninja: no work to do.
> [1-2/2] 🌑 regression/nix-ast-dump                 0/30s^M1/2 server                         FAIL            0.06s   killed by signal 11 SIGSEGV
> >>> MALLOC_PERTURB_=140 /private/tmp/nix-build-nixd-1.0.0.drv-0/source/build/lib/nixd/test-server
> 
> [2/2] 🌒 regression/nix-ast-dump                   0/30s^M2/2 regression/nix-ast-dump        FAIL            0.23s   exit status 1
> >>> MESON_BUILD_ROOT=/private/tmp/nix-build-nixd-1.0.0.drv-0/source/build PATH=/nix/store/g1awsg4l4kqbp34rg0a3jqj8lphfigmn-meson-1.1.0/bin:/nix/store/>
>  ✀  
> -- Testing: 1 tests, 1 workers --
> FAIL: nixd :: all-grammar.nix (1 of 1)
> ******************** TEST 'nixd :: all-grammar.nix' FAILED ********************
> Script:
> --
> : 'RUN: at line 1';   nix-ast-dump /private/tmp/nix-build-nixd-1.0.0.drv-0/source/tools/nix-ast-dump/test/all-grammar.nix | FileCheck /private/tmp/nix>
> --
> Exit Code: 2
> 
> Command Output (stdout):
> --
> $ ":" "RUN: at line 1"
> $ "nix-ast-dump" "/private/tmp/nix-build-nixd-1.0.0.drv-0/source/tools/nix-ast-dump/test/all-grammar.nix"
> note: command had no output on stdout or stderr
> error: command failed with exit status: -11
> $ "FileCheck" "/private/tmp/nix-build-nixd-1.0.0.drv-0/source/tools/nix-ast-dump/test/all-grammar.nix"
> # command stderr:
> FileCheck error: '<stdin>' is empty.
> FileCheck command line:  FileCheck /private/tmp/nix-build-nixd-1.0.0.drv-0/source/tools/nix-ast-dump/test/all-grammar.nix
> 
> error: command failed with exit status: 2
> 
> --
> 
> ********************
> ********************
> Failed Tests (1):
>   nixd :: all-grammar.nix
> 
> 
> Testing Time: 0.13s
>   Failed: 1
> 
> 
> 
> Summary of Failures:
> 
> 1/2 server                  FAIL            0.06s   killed by signal 11 SIGSEGV
> 2/2 regression/nix-ast-dump FAIL            0.23s   exit status 1
> 
> Ok:                 0   
> Expected Fail:      0   
> Fail:               2   
> Unexpected Pass:    0   
> Skipped:            0   
> Timeout:            0   
> 
> Full log written to /private/tmp/nix-build-nixd-1.0.0.drv-0/source/build/meson-logs/testlog.txt
> ```
https://github.com/nix-community/nixd/issues/107
