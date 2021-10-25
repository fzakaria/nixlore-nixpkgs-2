From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: himalaya: 0.5.1
Date: Mon, 25 Oct 2021 11:42:44 +0000
Message-ID: <142846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142846
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Checklist

- [x] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name
`nix search` name: himalaya

current version: 0.4.0
desired version: 0.5.1

###### Notify maintainers

maintainers: @yanganto

###### Note for maintainers

https://github.com/soywod/himalaya/releases/tag/v0.5.1

I tried this but didn't work for me. I don't know anything about Rust tooling.
```
diff --git a/pkgs/applications/networking/mailreaders/himalaya/default.nix b/pkgs/applications/networking/mailreaders/himalaya/default.nix
index b1c709b055b..6218393fb84 100644
--- a/pkgs/applications/networking/mailreaders/himalaya/default.nix
+++ b/pkgs/applications/networking/mailreaders/himalaya/default.nix
@@ -11,16 +11,16 @@
 }:
 rustPlatform.buildRustPackage rec {
   pname = "himalaya";
-  version = "0.4.0";
+  version = "0.5.1";
 
   src = fetchFromGitHub {
     owner = "soywod";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-6RgT/SxO4vsk8Yx2AbaNIFvnAvgDmeTXvb/v6nUJxhc=";
+    sha256 = "sha256-BmV4kekl0QDbX/ueSrWM5jRvqr6WQeZIs7hiXhiHBSI=";
   };
 
-  cargoSha256 = "sha256-NEuIh7FwIdAWzlChna3+G0VukfV8nYZfVWa+3LxQCIA=";
+  cargoSha256 = "sha256-lu5xVuAw9yTeQr3gpiW5g5bdm7Alf0YXmlbSkPaXhk0=";
 
   # use --lib flag to avoid test with imap server
   # https://github.com/soywod/himalaya/issues/145
```
```
running tests
Executing cargoCheckHook
++ cargo test -j 8 --release --target x86_64-unknown-linux-gnu --frozen --lib -- --test-threads=8
error: no library targets found in package `himalaya`
error: builder for '/nix/store/z11prbbw9sajqx80bd41bdn6xps8qp4m-himalaya-0.5.1.drv' failed with exit code 101
error: 1 dependencies of derivation '/nix/store/24di5ci22jrr3gyha1q3rfd1zxr8iska-himalaya-0.5.1-fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zfbk21wn6i6s8p5cpqg5bd8b1hbw8cac-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zda8zchqrqdaghp85y3sikb0rz1gn0l0-vim-pack-dir.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gylvgx99ig456nd8i4v0gvvfkr6w2ab2-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/j3nnjgfix82wjk9ylpmlh2ng3b8zd7nh-unit-home-manager-toastal.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9v0gs77l71qr0z1bw5gim5ql29fc36kx-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cs6i244lyhrv7vkdahj93d8k6qq7hfxb-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/h1fdm7m4n3jp0f468wg08dp4s7cpc9vv-nixos-system-teff-21.11.git.44403b728b3M.drv' failed to build
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142846
