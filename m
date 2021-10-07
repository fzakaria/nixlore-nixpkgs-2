From: "svend" <svend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hurl fails to build on Darwin
Date: Thu, 07 Oct 2021 17:22:25 +0000
Message-ID: <140870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140870
X-GitHub-Login: svend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The `hurl` package fails to build on Darwin. The build error is:

```
       >   = note: ld: library not found for -lcurl
       >           clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
```

### Steps To Reproduce

Steps to reproduce the behavior on Darwin/macOS:

1. `git checkout ee084c02040e864eeeb4cf4f8538d92f7c675671`
2. `nix build .#hurl`

### Expected behavior

Build completes without error.

### Additional context

Adding curl to the build inputs fixes the issue for me, but since it builds without this on Linux, I'm not sure if this is the right solution.

``` diff
diff --git pkgs/tools/networking/hurl/default.nix pkgs/tools/networking/hurl/default.nix
index 7caabc9d37c..34a69eaf31a 100644
--- pkgs/tools/networking/hurl/default.nix
+++ pkgs/tools/networking/hurl/default.nix
@@ -2,6 +2,7 @@
 , rustPlatform
 , fetchFromGitHub
 , pkg-config
+, curl
 , libxml2
 , openssl
 }:
@@ -22,6 +23,7 @@ rustPlatform.buildRustPackage rec {
   ];
 
   buildInputs = [
+    curl
     libxml2
     openssl
   ];
```

### Notify maintainers

@eonpatapon

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.6.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4pre20210908_3c56f62`
 - channels(ssorensen): `"nixpkgs-21.03pre244772.502845c3e31"`
 - nixpkgs: `/Users/ssorensen/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/140870
