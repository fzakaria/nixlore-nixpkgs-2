From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hadoop: 3.3.5 -> 3.3.6, build container executor from source
Date: Sat, 21 Oct 2023 03:24:56 +0000
Message-ID: <256449.c1773636697@nixpkgs.nixlore.dev>
In-Reply-To: <256449@nixpkgs.nixlore.dev>
References: <256449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256449#issuecomment-1773636697
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The darwin eval and build fixes strikes me as odd, but i am unable to test. Is there reason to believe this will work on darwin? Is containerExecutor an optional dependency?

```
nix-repl> :lf .
warning: Git tree '/home/illustris/src/nixpkgs/.worktree/hadoop' is dirty
Added 16 variables.

nix-repl> legacyPackages.x86_64-darwin.hadoop
error:
       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'hadoop-3.3.6'
         whose name attribute is located at /nix/store/718xpf1lqi4pqfa6xlh738sklvjm984k-source/pkgs/stdenv/generic/make-derivation.nix:300:7

       … while evaluating attribute 'buildInputs' of derivation 'hadoop-3.3.6'

         at /nix/store/718xpf1lqi4pqfa6xlh738sklvjm984k-source/pkgs/stdenv/generic/make-derivation.nix:347:7:

          346|       depsHostHost                = lib.elemAt (lib.elemAt dependencies 1) 0;
          347|       buildInputs                 = lib.elemAt (lib.elemAt dependencies 1) 1;
             |       ^
          348|       depsTargetTarget            = lib.elemAt (lib.elemAt dependencies 2) 0;

       error: Package ‘libtirpc-1.3.3’ in /nix/store/718xpf1lqi4pqfa6xlh738sklvjm984k-source/pkgs/development/libraries/ti-rpc/default.nix:31 is not available on the requested hostPlatform:
         hostPlatform.config = "x86_64-apple-darwin"
         package.meta.platforms = [
           "aarch64-linux"
           "armv5tel-linux"
           "armv6l-linux"
           "armv7a-linux"
           "armv7l-linux"
           "i686-linux"
           "loongarch64-linux"
           "m68k-linux"
           "microblaze-linux"
           "microblazeel-linux"
           "mips-linux"
           "mips64-linux"
           "mips64el-linux"
           "mipsel-linux"
           "powerpc64-linux"
           "powerpc64le-linux"
           "riscv32-linux"
           "riscv64-linux"
           "s390-linux"
           "s390x-linux"
           "x86_64-linux"
         ]
         package.meta.badPlatforms = [ ]
       , refusing to evaluate.

       a) To temporarily allow packages that are unsupported for this system, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1

        Note: For `nix shell`, `nix build`, `nix develop` or any other Nix 2.4+
        (Flake) command, `--impure` must be passed in order to read this
        environment variable.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowUnsupportedSystem = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnsupportedSystem = true; }
       to ~/.config/nixpkgs/config.nix.
```

libtirpc is not supported on Darwin. The commit that fixes the eval on darwin (https://github.com/NixOS/nixpkgs/pull/256449/commits/21fa56c145258730be931cb870094b87997429cf) just drops buildInputs from darwin because none of the native code in the upstream release is usable on mac anyway.

As for removing container executor for mac, it is a setuid linux binary used by the YARN Nodemanager to set up cgroups before starting a new container.  The hadoop (and spark) packages for mac in nixpkgs are meant to be used as clients to interact with clusters. You don't need container executor for that.
