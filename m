From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildCrystalPackage doesn't link amber properly
Date: Mon, 08 Aug 2022 23:34:35 +0000
Message-ID: <185740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185740
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

While trying to package `amber`, I'm running into a weird failure in `buildCrystalPackage` linking step, but I can't quite figure out where. I believe this is likely something in the builder interface, but needs more debugging.

### Steps To Reproduce

1. Create a definition for amber:
```
crystal.buildCrystalPackage rec {
          pname = "amber";
          version = "1.2.2";
          src = pkgs.fetchFromGitHub {
            owner = "amberframework";
            repo = pname;
            rev = "v${version}";
            hash = "sha256-gYg1Slsa2VaLhsvssc7xvfZPDExBTn316y7OmpN6l2o=";
          };
          format = "shards";
          shardsFile = ./amber-shards.nix ;
          nativeBuildInputs = [ pkg-config ];
          preConfigure = ''
            cp ${./amber-shard.lock} shard.lock
          '';
          options = [ "--verbose" ];
        }
```
(generating the shard.lock and running it through crystal2nix first)
2. Try to build it with release-22.05
3. Get the linker error:
```
Dependencies are satisfied
Building: amber
crystal build -o /build/source/bin/amber src/amber/cli.cr --verbose
Error target amber failed to compile:
impure path `/homeless-shelter/.cache/crystal/build-source-lib-teeplate-src-lib-file_tree-macros-directory.cr/macro_run' used in link
collect2: error: ld returned 1 exit status
Error: execution of command failed with code: 1: `gcc "${@}" -o /homeless-shelter/.cache/crystal/build-source-lib-teeplate-src-lib-file_tree-macros-directory.cr/macro_run  -rdynamic -L/nix/store/nd5z24qwvx7nhfzjp64zi1pw1mp2jz2g-boehm-gc-8.0.6/lib -L/nix/store/ss92csq9n6g9l8fxbcf6yg1gl68vpszx-libatomic_ops-7.6.12/lib -L/nix/store/l4sxd7mkm9408s8g46alkr1byrw051qq-pcre-8.45/lib -L/nix/store/imjp18n6z4r0k6h4w7ckrzkvf3jrhr6k-libevent-2.1.12/lib -L/nix/store/ml01aw3q1zvs0ncrliv34apl11f0lsx3-libyaml-0.2.5/lib -L/nix/store/q7k32ydcqlram7f0l6b1y2c4cs07765y-zlib-1.2.12/lib -L/nix/store/kjg23ai2wb6p3sqpfkdd3xina8ci927z-libxml2-2.9.14/lib -L/nix/store/nwf2y0nc48ybim56308cr5ccvwkabcqc-openssl-1.1.1q/lib -lpcre -lm -lgc -lpthread -levent -lrt -ldl`
```

### Expected behavior

Built package.

### Notify maintainers
@Artturin @peterhoeg 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.13-200.fc36.x86_64, Fedora Linux, 36 (KDE Plasma), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - channels(viraptor): `"home-manager-22.05.tar.gz, nixos-master, nixpkgs-22.05"`
 - nixpkgs: `/home/viraptor/.nix-defexpr/channels/nixpkgs`
 ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/185740
