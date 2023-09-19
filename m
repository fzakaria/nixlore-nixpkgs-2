From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/immich: init at 1.79.1
Date: Tue, 19 Sep 2023 21:08:15 +0000
Message-ID: <244803.c1726467946@nixpkgs.nixlore.dev>
In-Reply-To: <244803@nixpkgs.nixlore.dev>
References: <244803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244803#issuecomment-1726467946
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dont think it does
```
       … while evaluating derivation 'immich-machine-learning-1.75.1'
         whose name attribute is located at /nix/store/mj9drg7669lnca25lmrssjnslanxr5fs-source/pkgs/stdenv/generic/make-derivation.nix:300:7

       … while evaluating attribute 'propagatedBuildInputs' of derivation 'immich-machine-learning-1.75.1'

         at /nix/store/mj9drg7669lnca25lmrssjnslanxr5fs-source/pkgs/stdenv/generic/make-derivation.nix:354:7:

          353|       depsHostHostPropagated      = lib.elemAt (lib.elemAt propagatedDependencies 1) 0;
          354|       propagatedBuildInputs       = lib.elemAt (lib.elemAt propagatedDependencies 1) 1;
             |       ^
          355|       depsTargetTargetPropagated  = lib.elemAt (lib.elemAt propagatedDependencies 2) 0;

       … from call site

         at /nix/store/mj9drg7669lnca25lmrssjnslanxr5fs-source/pkgs/stdenv/generic/check-meta.nix:450:16:

          449|         {
          450|           no = handleEvalIssue { inherit meta attrs; } { inherit (validity) reason errormsg; };
             |                ^
          451|           warn = handleEvalWarning { inherit meta attrs; } { inherit (validity) reason errormsg; };

       … while calling 'handleEvalIssue'

         at /nix/store/mj9drg7669lnca25lmrssjnslanxr5fs-source/pkgs/stdenv/generic/check-meta.nix:226:38:

          225|
          226|   handleEvalIssue = { meta, attrs }: { reason , errormsg ? "" }:
             |                                      ^
          227|     let

       error: Package ‘python3.11-insightface-0.7.3’ in /nix/store/mj9drg7669lnca25lmrssjnslanxr5fs-source/pkgs/development/python-modules/insightface/default.nix:75 is marked as broken, refusing to evaluate.

       a) To temporarily allow broken packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_BROKEN=1

        Note: For `nix shell`, `nix build`, `nix develop` or any other Nix 2.4+
        (Flake) command, `--impure` must be passed in order to read this
        environment variable.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowBroken = true; }
       in configuration.nix to override this.
```
