From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildGoModule: module fod wants different hashes
Date: Tue, 13 Dec 2022 03:57:40 +0000
Message-ID: <205842.c1347708681@nixpkgs.nixlore.dev>
In-Reply-To: <205842@nixpkgs.nixlore.dev>
References: <205842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205842#issuecomment-1347708681
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've checked again, still consistent hashes.

```diff
diff --git a/flake.nix b/flake.nix
index 3790276..1d11b1d 100644
--- a/flake.nix
+++ b/flake.nix
@@ -4,7 +4,7 @@
       pname = "paas-k8s-controller";
       version = "latest";
       src = ./.;
-      vendorHash = "sha256-GUmClldvOyqEiTl8yp3ERFDJ8BP/mDkIABmpwdkVLlg=";
+      vendorHash = "";
       proxyVendor = true;
     };
   };
```
```
warning: Git tree '/Users/zowoq/Downloads/app.paas-k8s-controller' is dirty
warning: found empty hash, assuming 'sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA='
error: hash mismatch in fixed-output derivation '/nix/store/mn14a6r8ml09cz3jrcga1in5pmwi4kzv-paas-k8s-controller-latest-go-modules.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-ibK7FgXNMPZa+F/Um2lG9pjaxoOMaJ6H5/qsVtoLgqM=
error: 1 dependencies of derivation '/nix/store/br9sv4b8gy40jixrm8zrvqjg0y67znmk-paas-k8s-controller-latest.drv' failed to build
```

```diff
diff --git a/flake.nix b/flake.nix
index 3790276..abe2c24 100644
--- a/flake.nix
+++ b/flake.nix
@@ -1,10 +1,10 @@
 {
   outputs = {nixpkgs, ...}: {
-    packages.x86_64-darwin.default = nixpkgs.legacyPackages.x86_64-darwin.buildGoModule {
+    packages.x86_64-linux.default = nixpkgs.legacyPackages.x86_64-linux.buildGoModule {
       pname = "paas-k8s-controller";
       version = "latest";
       src = ./.;
-      vendorHash = "sha256-GUmClldvOyqEiTl8yp3ERFDJ8BP/mDkIABmpwdkVLlg=";
+      vendorHash = "";
       proxyVendor = true;
     };
   };
```
```
warning: Git tree '/Users/zowoq/Downloads/app.paas-k8s-controller' is dirty
warning: found empty hash, assuming 'sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA='
error: hash mismatch in fixed-output derivation '/nix/store/w66jg48gpa9bjvi2s4pnmpz9llrf9qcj-paas-k8s-controller-latest-go-modules.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-ibK7FgXNMPZa+F/Um2lG9pjaxoOMaJ6H5/qsVtoLgqM=
error: 1 dependencies of derivation '/nix/store/ynrc20lgx209a54sh9c4j7a43n014sx2-paas-k8s-controller-latest.drv' failed to build
```
