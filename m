From: "Hoverbear" <Hoverbear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rustPlatform.buildRustPackage: support debug builds
Date: Wed, 03 Mar 2021 18:15:37 +0000
Message-ID: <115008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115008
X-GitHub-Login: Hoverbear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Permits the `rustPlatform.buildRustPackage` system to handle `debug` builds.

On `master` right now, the following fails:
```shell
git apply <<EOF
diff --git a/pkgs/tools/text/ripgrep/default.nix b/pkgs/tools/text/ripgrep/default.nix
index 8c9eef9cc3d..2c6511e887f 100644
--- a/pkgs/tools/text/ripgrep/default.nix
+++ b/pkgs/tools/text/ripgrep/default.nix
@@ -21,6 +21,7 @@ rustPlatform.buildRustPackage rec {
   };
 
   cargoSha256 = "03wf9r2csi6jpa7v5sw5lpxkrk4wfzwmzx7k3991q3bdjzcwnnwp";
+  buildType = "debug";
 
   cargoBuildFlags = lib.optional withPCRE2 "--features pcre2";

EOF
nix build -f . ripgrep
```
The result is:
```shell
error: --- Error ------------------------------------------------------------------------------------------------------------------------------------------------------- nix
builder for '/nix/store/6lszgmplakcwmss3dhvc5xd0wxxvryyq-ripgrep-12.1.1.drv' failed with exit code 1; last 10 log lines:
  configuring
  building
  Executing cargoBuildHook
  ++ env CC_x86_64-unknown-linux-gnu=/nix/store/ca37d3qrydh0wpw40kswsx30j8dyzxh2-gcc-wrapper-10.2.0/bin/cc CXX_x86_64-unknown-linux-gnu=/nix/store/ca37d3qrydh0wpw40kswsx30j8dyzxh2-gcc-wrapper-10.2.0/bin/c++ CC_x86_64-unknown-linux-gnu=/nix/store/ca37d3qrydh0wpw40kswsx30j8dyzxh2-gcc-wrapper-10.2.0/bin/cc CXX_x86_64-unknown-linux-gnu=/nix/store/ca37d3qrydh0wpw40kswsx30j8dyzxh2-gcc-wrapper-10.2.0/bin/c++ cargo build -j 32 --target x86_64-unknown-linux-gnu --frozen --debug --features pcre2
  error: Found argument '--debug' which wasn't expected, or isn't valid in this context
  
  USAGE:
      cargo build --frozen --jobs <N> --target <TRIPLE>...
  
  For more information try --help
```
On this branch, the command above succeeds. This is because we no longer pass the non-existing `--debug` command. Rust does not have a `--debug` build option, by default builds are in debug.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/115008
base-commit: a9fc5a39c5f686ab2e54a48b0c94ecd4c165c00e
