From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-gadget: 0.14.0 -> 0.15.0
Date: Wed, 05 Apr 2023 16:52:02 +0000
Message-ID: <224819.c1497821640@nixpkgs.nixlore.dev>
In-Reply-To: <224819@nixpkgs.nixlore.dev>
References: <224819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224819#issuecomment-1497821640
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to require CGO now.
Note the line
```
imports github.com/seccomp/libseccomp-golang: build constraints exclude all Go files in /build/source/vendor/github.com/seccomp/libseccomp-golang
```
when building with `CGO_ENABLED = 0;`:

```
this derivation will be built:
  /nix/store/jmscgs1ccpvcy4fxpgh308annc09lfvz-kubectl-gadget-0.15.0.drv
building '/nix/store/jmscgs1ccpvcy4fxpgh308annc09lfvz-kubectl-gadget-0.15.0.drv'...
unpacking sources
unpacking source archive /nix/store/4fyaqmfzvq5y5ypzzixfi2r5iwjpk8sn-source
source root is source
patching sources
configuring
building
Building subPackage ././cmd/kubectl-gadget
package github.com/inspektor-gadget/inspektor-gadget/cmd/kubectl-gadget
        imports github.com/inspektor-gadget/inspektor-gadget/pkg/all-gadgets
        imports github.com/inspektor-gadget/inspektor-gadget/pkg/gadgets/trace/capabilities/tracer
        imports github.com/seccomp/libseccomp-golang: build constraints exclude all Go files in /build/source/vendor/github.com/seccomp/libseccomp-golang
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7hpdyhdrpphlk69493mw2f5qrb8c1z8f-kubectl-gadget-0.15.0
checking for references to /build/ in /nix/store/7hpdyhdrpphlk69493mw2f5qrb8c1z8f-kubectl-gadget-0.15.0...
patching script interpreter paths in /nix/store/7hpdyhdrpphlk69493mw2f5qrb8c1z8f-kubectl-gadget-0.15.0
```

Use the following diff instead:
```diff
diff --git a/pkgs/applications/networking/cluster/kubectl-gadget/default.nix b/pkgs/applications/networking/cluster/kubectl-gadget/default.nix
index 1ef31d1f118..db5ec0ba46a 100644
--- a/pkgs/applications/networking/cluster/kubectl-gadget/default.nix
+++ b/pkgs/applications/networking/cluster/kubectl-gadget/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildGoModule, fetchFromGitHub }:
+{ lib, buildGoModule, fetchFromGitHub, pkg-config, libseccomp }:
 
 buildGoModule rec {
   pname = "kubectl-gadget";
@@ -13,7 +13,9 @@ buildGoModule rec {
 
   vendorHash = "sha256-Y76Y3KR80dCx8+f6M0h5J6glGQGhXYE2KQM4jdJcDEM=";
 
-  CGO_ENABLED = 0;
+  CGO_ENABLED = 1;
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ libseccomp ];
 
   ldflags = [
     "-X main.version=v${version}"
```

```bash
❯ nix-build -A kubectl-gadget
/nix/store/hqv1f84bvi0gi1n13rmmf1api3d8d7j9-kubectl-gadget-0.15.0

❯ tree /nix/store/hqv1f84bvi0gi1n13rmmf1api3d8d7j9-kubectl-gadget-0.15.0
/nix/store/hqv1f84bvi0gi1n13rmmf1api3d8d7j9-kubectl-gadget-0.15.0
└── bin
    └── kubectl-gadget

1 directory, 1 file

❯ /nix/store/hqv1f84bvi0gi1n13rmmf1api3d8d7j9-kubectl-gadget-0.15.0/bin/kubectl-gadget version
Client version: v0.15.0
[...]
```
