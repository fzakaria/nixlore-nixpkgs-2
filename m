From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: google-cloud-sdk.withExtraComponents: fails due to missing libcrypt
Date: Wed, 29 Mar 2023 21:46:28 +0000
Message-ID: <223805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223805
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`google-cloud-sdk.withExtraComponents` fails even with an empty array passed as an argument.

### Steps To Reproduce
```bash
$ cd $NIXPKGS_CHECKOUT
$ nix build --impure --expr "with builtins.getFlake \"$PWD\"; legacyPackages.\${builtins.currentSystem}.google-cloud-sdk.withExtraComponents []"
```
### Expected behavior

That it would build successfully.

### Screenshots
```bash
$ nix build --impure --expr 'with builtins.getFlake "/home/john/code/repos/mine/JohnOS"; (builtins.elemAt nixosConfigurations.framework-laptop.config.home-manager.users.john.home.packages 30)'
error: builder for '/nix/store/q00anv3nnrdvs3fbvd199nppsfvn5p9w-bundled-python3-unix-linux-x86_64-3.9.12.drv' failed with exit code 1;
       last 10 log lines:
       > auto-patchelf: 4 dependencies could not be satisfied
       > error: auto-patchelf could not satisfy dependency libcrypt.so.1 wanted by /nix/store/is05j1lzydh3i0i32c838hnq4vvvr8f4-bundled-python3-unix-linux-x86_64-3.9.12/google-cloud-sdk/platform/bundledpythonunix/bin/python3
       > error: auto-patchelf could not satisfy dependency libcrypt.so.1 wanted by /nix/store/is05j1lzydh3i0i32c838hnq4vvvr8f4-bundled-python3-unix-linux-x86_64-3.9.12/google-cloud-sdk/platform/bundledpythonunix/bin/python3.9
       > error: auto-patchelf could not satisfy dependency libcrypt.so.1 wanted by /nix/store/is05j1lzydh3i0i32c838hnq4vvvr8f4-bundled-python3-unix-linux-x86_64-3.9.12/google-cloud-sdk/platform/bundledpythonunix/lib/libpython3.9.so.1.0
       > error: auto-patchelf could not satisfy dependency libcrypt.so.1 wanted by /nix/store/is05j1lzydh3i0i32c838hnq4vvvr8f4-bundled-python3-unix-linux-x86_64-3.9.12/google-cloud-sdk/platform/bundledpythonunix/lib/libpython3.9.so
       > auto-patchelf failed to find all the required dependencies.
       > Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
       > /nix/store/gfjpk3574r2vzi04r25122mzyrb67h3j-stdenv-linux/setup: line 79: pop_var_context: head of shell_variables not a function context
       > /nix/store/gfjpk3574r2vzi04r25122mzyrb67h3j-stdenv-linux/setup: line 1457: pop_var_context: head of shell_variables not a function context
       > /nix/store/gfjpk3574r2vzi04r25122mzyrb67h3j-stdenv-linux/setup: line 1594: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/q00anv3nnrdvs3fbvd199nppsfvn5p9w-bundled-python3-unix-linux-x86_64-3.9.12.drv'.
error (ignored): error: cannot unlink '/tmp/nix-build-rustc-bootstrap-1.66.1.drv-5/rust-1.66.1-x86_64-unknown-linux-gnu/rust-docs/share/doc/rust/html/core/arch/x86_64': Directory not empty
error: 1 dependencies of derivation '/nix/store/a5491sbd2lvil9frmqdlgc27lrly8f33-google-cloud-sdk-408.0.1.drv' failed to build
```
### Additional contextf
I've bisected the problem commit down to 578fb7fd1ff1bee335fbcfe6df745c6cab914e6d. But, I don't know why this would require a new dependency in `google-cloud-sdk` (and only when it's built `withExtraComponents`). But, I do have an open PR which solves this problem by adding `libxcrypt` to `buildInputs` of the derivation. Any commentary on _why_ this is happening is more than welcome.

My best guess is that it's because `libxcrypt` now only exposes `libcrypt.so.2` (avoiding backward compatibility with `glibc`). `libxcrypt-legacy` has been added in the interim which exposes `libcrypt.so.1`. But, I'm still not sure why this only applies to the `gcloud` components.

### Notify maintainers

@iAmMrinal0 @pradyuman @stephenmw @zimbatm

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.6-JohnOS, NixOS, 23.05 (Stoat), 23.05.20230316.ae65ff2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.0pre20230315_eb56cb7`
 - nixpkgs: `/nix/store/4miq0lkk9yfgdn2cb27wy4y44vc9kxl0-source`
 ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/223805
