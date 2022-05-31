From: "alex-ameen" <alex-ameen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Revert "Add mingwW64-llvm cross-system.""
Date: Tue, 31 May 2022 15:53:00 +0000
Message-ID: <173498.c1142314051@nixpkgs.nixlore.dev>
In-Reply-To: <173498@nixpkgs.nixlore.dev>
References: <173498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173498#issuecomment-1142314051
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reviewed those patches recently for `libtool` and rejected them because
they improperly handle flag specs, and will cause static linkage to become
high risk for ABI conflicts.

If you can be certain that those patches will only be applied to individual
derivations I think it lowers the risk, but be on the lookout for ABI
issues especially in C++.

On Tue, May 31, 2022, 5:25 AM sternenseemann ***@***.***>
wrote:

> ***@***.**** commented on this pull request.
>
> Overall looks okay to me, but I can't really comment on the libtool
> patches and haven't tested it.
>
> Doing things for LLVM >= 13 as long as it includes git is okay, may be
> nice to add it for 11 and 12 as well so it hits our default versions may be
> nice as well, but not a requirement.
> ------------------------------
>
> In pkgs/build-support/bintools-wrapper/default.nix
> <https://github.com/NixOS/nixpkgs/pull/173498#discussion_r885451271>:
>
> > +    ##
>
> +    ## Set the default machine type so that $prefix-ld.lld uses the COFF driver for --help
>
> +    ##
>
> +    ## Needed because autotools parses --help for linker features...
>
> +    ##
>
> +    + optionalString (isLld && stdenv.targetPlatform.isWindows) (let
>
> +      mtype =
>
> +        /**/ if targetPlatform.isx86_32 then "i386pe"
>
> +        else if targetPlatform.isx86_64 then "i386pep"
>
> +        else if targetPlatform.isAarch32 then "thumb2pe"
>
> +        else if targetPlatform.isAarch64 then "arm64pe"
>
> +        else throw "unsupported target arch for lld";
>
> +    in ''
>
> +      export mtype=${mtype}
>
> +      substituteAll ${./add-lld-ldflags-before.sh} add-local-ldflags-before.sh
>
> +      cat add-local-ldflags-before.sh >> $out/nix-support/add-local-ldflags-before.sh
>
>
> Can you change the other writes to
> $out/nix-support/add-local-ldflags-before.sh to append as well? I'm a bit
> concerned that somebody starts overwriting additions accidentally by
> reordering code in here.
> ------------------------------
>
> In pkgs/development/compilers/llvm/13/bintools/default.nix
> <https://github.com/NixOS/nixpkgs/pull/173498#discussion_r885453021>:
>
> >
>
>  let
>
>    prefix =
>
>      if stdenv.hostPlatform != stdenv.targetPlatform
>
>      then "${stdenv.targetPlatform.config}-"
>
>      else "";
>
> -in runCommand "llvm-binutils-${version}" { preferLocalBuild = true; } ''
>
> +in runCommand "llvm-binutils-${version}" {
>
> +  preferLocalBuild = true;
>
> +  passthru = {
>
> +    isLld = true;
>
> +    targetPrefix = prefix;
>
>
> Why don't the other LLVM versions have a targetPrefix passthru now?
> ------------------------------
>
> In pkgs/development/compilers/llvm/13/bintools/default.nix
> <https://github.com/NixOS/nixpkgs/pull/173498#discussion_r885453743>:
>
> > @@ -26,4 +32,7 @@ in runCommand "llvm-binutils-${version}" { preferLocalBuild = true; } ''
>
>     ln -s ${llvm}/bin/llvm-strip $out/bin/${prefix}strip
>
>
>
>     ln -s ${lld}/bin/lld $out/bin/${prefix}ld
>
> -''
>
> +'' + lib.optionalString stdenv.targetPlatform.isWindows ''
>
> +   ln -s ${llvm}/bin/llvm-windres $out/bin/${prefix}windres
>
> +   ln -s ${llvm}/bin/llvm-dlltool $out/bin/${prefix}dlltool
>
> +'')
>
>
> Is this relevant to other LLVM versions as well? Note that unless you add
> any changes to llvmPackages 14 and llvmPackages_git, it'll likely get lost
> in the future.
> ------------------------------
>
> In pkgs/development/tools/misc/libtool/libtool2.nix
> <https://github.com/NixOS/nixpkgs/pull/173498#discussion_r885459372>:
>
> > @@ -23,6 +23,20 @@ stdenv.mkDerivation rec {
>
>    #   https://lists.gnu.org/archive/html/autotools-announce/2022-03/msg00000.html
>
>    FILECMD = "${file}/bin/file";
>
>
>
> +  patches = [
>
> +    # Patches from msys2 fixing various bugs with useClang platforms
>
> +    # targeting Windows. Especially https://debbugs.gnu.org/cgi/bugreport.cgi?bug=27866
>
> +    ./0002-cygwin-mingw-Create-UAC-manifest-files.mingw.patch
>
> +    ./0005-Fix-seems-to-be-moved.patch
>
> +    ./0006-Fix-strict-ansi-vs-posix.patch
>
> +    ./0007-fix-cr-for-awk-in-configure.all.patch
>
> +    ./0010-libtool-2.4.2-include-process-h.patch
>
> +    ./0011-Pick-up-clang_rt-static-archives-compiler-internal-l.patch
>
> +    ./0012-Prefer-response-files-over-linker-scripts-for-mingw-.patch
>
> +    ./0013-Allow-statically-linking-compiler-support-libraries-.patch
>
> +    ./0014-Support-llvm-objdump-f-output.patch
>
> +  ];
>
>
> Can't say anything w.r.t. these patches. Maybe we can pester @aakropotkin
> <https://github.com/aakropotkin> about this?
> ------------------------------
>
> In pkgs/development/libraries/libffi/default.nix
> <https://github.com/NixOS/nixpkgs/pull/173498#discussion_r885461112>:
>
> > @@ -45,6 +47,8 @@ stdenv.mkDerivation rec {
>
>
>
>    checkInputs = [ dejagnu ];
>
>
>
> +  nativeBuildInputs = lib.optional stdenv.hostPlatform.isWindows autoreconfHook;
>
>
> Can you add a comment why this is needed? I.e. is this a structural
> problem or will this fix itself in a future libffi release?
> ------------------------------
>
> In pkgs/development/libraries/gmp/6.x.nix
> <https://github.com/NixOS/nixpkgs/pull/173498#discussion_r885461357>:
>
> > @@ -29,7 +29,7 @@ let self = stdenv.mkDerivation rec {
>
>    passthru.static = self.out;
>
>
>
>    depsBuildBuild = [ buildPackages.stdenv.cc ];
>
> -  nativeBuildInputs = [ m4 ];
>
> +  nativeBuildInputs = [ m4 ] ++ lib.optional stdenv.hostPlatform.isWindows autoreconfHook;
>
>
> Can you add a comment why this is needed? I.e. is this a structural
> problem or will this fix itself in a future gmp release?
> ------------------------------
>
> In pkgs/development/compilers/llvm/13/libcxx/default.nix
> <https://github.com/NixOS/nixpkgs/pull/173498#discussion_r885466401>:
>
> > @@ -41,7 +41,13 @@ stdenv.mkDerivation rec {
>
>        "-DLIBCXX_ENABLE_THREADS=OFF"
>
>        "-DLIBCXX_ENABLE_FILESYSTEM=OFF"
>
>        "-DLIBCXX_ENABLE_EXCEPTIONS=OFF"
>
> -    ] ++ lib.optional (!enableShared) "-DLIBCXX_ENABLE_SHARED=OFF";
>
> +    ]
>
> +    ++ lib.optional (!enableShared) "-DLIBCXX_ENABLE_SHARED=OFF"
>
> +    ++ lib.optionals (!headersOnly && libcxxabi.semi-static) [
>
> +      "-DLIBCXX_ENABLE_STATIC_ABI_LIBRARY=TRUE"
>
> +      "-DLIBCXX_CXX_ABI_LIBRARY_PATH=${libcxxabi}/lib"
>
> +    ] ++ lib.optional (!headersOnly && libcxxabi.useLLVMUnwinder)
>
> +      "-DLIBCXXABI_USE_LLVM_UNWINDER=ON";
>
>
> Still confused about this one…
> ------------------------------
>
> In pkgs/development/compilers/llvm/13/libcxxabi/default.nix
> <https://github.com/NixOS/nixpkgs/pull/173498#discussion_r885467033>:
>
> >
>
> -stdenv.mkDerivation rec {
>
> +  enableShared' = enableShared && !semi-static;
>
>
> Maybe onlyEnableShared is clearer?
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/173498#pullrequestreview-990181206>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AA3ORYRAH7LEHFIJJ5HLD3DVMXSKHANCNFSM5WIUDRZQ>
> .
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>
