From: "dscottboggs" <dscottboggs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: xquartz
Date: Thu, 13 Jul 2023 14:07:52 +0000
Message-ID: <243101.c1634312712@nixpkgs.nixlore.dev>
In-Reply-To: <243101@nixpkgs.nixlore.dev>
References: <243101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243101#issuecomment-1634312712
X-GitHub-Login: dscottboggs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error:
       … while calling the 'derivationStrict' builtin

         at //builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'shell'
         whose name attribute is located at /nix/store/d0vrhisgss9grsvmiqs9z9mn5vv6gz1r-nixpkgs/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:303:7

       … while evaluating attribute 'buildInputs' of derivation 'shell'

         at /nix/store/d0vrhisgss9grsvmiqs9z9mn5vv6gz1r-nixpkgs/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:350:7:

          349|       depsHostHost                = lib.elemAt (lib.elemAt dependencies 1) 0;
          350|       buildInputs                 = lib.elemAt (lib.elemAt dependencies 1) 1;
             |       ^
          351|       depsTargetTarget            = lib.elemAt (lib.elemAt dependencies 2) 0;

       … while evaluating derivation 'xquartz-21.1.8'
         whose name attribute is located at /nix/store/d0vrhisgss9grsvmiqs9z9mn5vv6gz1r-nixpkgs/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:303:7

       … while evaluating attribute 'installPhase' of derivation 'xquartz-21.1.8'

         at /nix/store/d0vrhisgss9grsvmiqs9z9mn5vv6gz1r-nixpkgs/nixpkgs/pkgs/servers/x11/xquartz/default.nix:106:3:

          105|
          106|   installPhase = ''
             |   ^
          107|     cp -rT ${xorg.xinit} $out

       … while evaluating derivation 'xinit-1.4.2'
         whose name attribute is located at /nix/store/d0vrhisgss9grsvmiqs9z9mn5vv6gz1r-nixpkgs/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:303:7

       … while evaluating attribute 'configureFlags' of derivation 'xinit-1.4.2'

         at /nix/store/d0vrhisgss9grsvmiqs9z9mn5vv6gz1r-nixpkgs/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:361:7:

          360|       # This parameter is sometimes a string, sometimes null, and sometimes a list, yuck
          361|       configureFlags = let inherit (lib) optional elem; in
             |       ^
          362|         configureFlags

       … while evaluating derivation 'xorg-server-21.1.8'
         whose name attribute is located at /nix/store/d0vrhisgss9grsvmiqs9z9mn5vv6gz1r-nixpkgs/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:303:7

       … while evaluating attribute 'postInstall' of derivation 'xorg-server-21.1.8'

         at /nix/store/d0vrhisgss9grsvmiqs9z9mn5vv6gz1r-nixpkgs/nixpkgs/pkgs/servers/x11/xorg/overrides.nix:800:9:

          799|         '';
          800|         postInstall = ''
             |         ^
          801|           rm -fr $out/share/X11/xkb/compiled

       … while evaluating derivation 'xorg-server-21.1.8'
         whose name attribute is located at /nix/store/d0vrhisgss9grsvmiqs9z9mn5vv6gz1r-nixpkgs/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:303:7

       … while evaluating attribute 'propagatedBuildInputs' of derivation 'xorg-server-21.1.8'

         at /nix/store/d0vrhisgss9grsvmiqs9z9mn5vv6gz1r-nixpkgs/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:357:7:

          356|       depsHostHostPropagated      = lib.elemAt (lib.elemAt propagatedDependencies 1) 0;
          357|       propagatedBuildInputs       = lib.elemAt (lib.elemAt propagatedDependencies 1) 1;
             |       ^
          358|       depsTargetTargetPropagated  = lib.elemAt (lib.elemAt propagatedDependencies 2) 0;

       … while evaluating derivation 'libGL-23.1.3'
         whose name attribute is located at /nix/store/d0vrhisgss9grsvmiqs9z9mn5vv6gz1r-nixpkgs/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:303:7

       … while evaluating attribute 'buildCommand' of derivation 'libGL-23.1.3'

         at /nix/store/d0vrhisgss9grsvmiqs9z9mn5vv6gz1r-nixpkgs/nixpkgs/pkgs/development/libraries/mesa/stubs.nix:17:3:

           16|   # the X extensions to OpenGL.
           17|   buildCommand = if stdenv.hostPlatform.isDarwin then ''
             |   ^
           18|     mkdir -p $out/nix-support $dev

       … from call site

         at /nix/store/d0vrhisgss9grsvmiqs9z9mn5vv6gz1r-nixpkgs/nixpkgs/pkgs/stdenv/generic/check-meta.nix:449:16:

          448|         {
          449|           no = handleEvalIssue { inherit meta attrs; } { inherit (validity) reason errormsg; };
             |                ^
          450|           warn = handleEvalWarning { inherit meta attrs; } { inherit (validity) reason errormsg; };

       … while calling 'handleEvalIssue'

         at /nix/store/d0vrhisgss9grsvmiqs9z9mn5vv6gz1r-nixpkgs/nixpkgs/pkgs/stdenv/generic/check-meta.nix:226:38:

          225|
          226|   handleEvalIssue = { meta, attrs }: { reason , errormsg ? "" }:
             |                                      ^
          227|     let

       error: Package ‘mesa-23.1.3’ in /nix/store/d0vrhisgss9grsvmiqs9z9mn5vv6gz1r-nixpkgs/nixpkgs/pkgs/development/libraries/mesa/default.nix:361 is marked as broken, refusing to evaluate.

       a) To temporarily allow broken packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_BROKEN=1

        Note: For `nix shell`, `nix build`, `nix develop` or any other Nix 2.4+
        (Flake) command, `--impure` must be passed in order to read this
        environment variable.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowBroken = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowBroken = true; }
       to ~/.config/nixpkgs/config.nix.

```
