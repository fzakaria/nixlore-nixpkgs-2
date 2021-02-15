From: "ldesgoui" <ldesgoui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linkerd-unstable contains no binary
Date: Mon, 15 Feb 2021 21:54:53 +0000
Message-ID: <113218.c779464928@nixpkgs.nixlore.dev>
In-Reply-To: <113218@nixpkgs.nixlore.dev>
References: <113218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113218#issuecomment-779464928
X-GitHub-Login: ldesgoui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have tried this after looking at upstream's build process:

```diff
diff --git a/pkgs/applications/networking/cluster/linkerd/default.nix b/pkgs/applications/networking/cluster/linkerd/default.nix
index 63e4e59ff45..fa79162b476 100644
--- a/pkgs/applications/networking/cluster/linkerd/default.nix
+++ b/pkgs/applications/networking/cluster/linkerd/default.nix
@@ -1,21 +1,35 @@
 { stdenv, fetchFromGitHub, buildGoModule }:
 
+let
+  version = "2.9.3";
+in
 buildGoModule {
-  pname = "linkerd-unstable";
-  version = "2020-05-01";
+  pname = "linkerd";
+  inherit version;
 
   src = fetchFromGitHub {
     owner = "linkerd";
     repo = "linkerd2";
-    rev = "9e9f3bb1e2aeab8cf20f98f5cad159bbb6f24883";
-    sha256 = "1pvj31wz1klwhcqga1m8kixdqsxwmppp9ix6r3wpp4dwfig45fm0";
+    rev = "stable-${version}";
+    sha256 = "0vdp40c608l8v748fwblk6hbpscp9xnf00y12frnxc1c1mb6n34y";
   };
 
-  vendorSha256 = "0vls58ld50jca5yn73kvg3lx4z83cc7skky54a90pkbj737y58pz";
+  vendorSha256 = "07k1vm93zga95hgcrf7na12gwv66n9qy9q65n010d6zsp0kiggpc";
 
-  doCheck = false;
+  preBuild = ''
+    go generate -mod=readonly ./pkg/charts/static
+    go generate -mod=readonly ./jaeger/static
+    go generate -mod=readonly ./multicluster/static
+    go generate -mod=readonly ./viz/static
+  '';
 
-  subPackages = [ "cli/cmd" ];
+  buildFlagsArray = [ "-tags=prod" ];
+
+  runVend = true; # same thing without
+
+  doCheck = true;
+
+  subPackages = [ "cli" ];
 
   meta = with stdenv.lib; {
     description = "A service mesh for Kubernetes and beyond";
```

It fails with

```
these derivations will be built:
  /nix/store/sybpyyfwa4mrpw1mlf4blqcl1dm53brz-linkerd-2.9.3.drv
building '/nix/store/sybpyyfwa4mrpw1mlf4blqcl1dm53brz-linkerd-2.9.3.drv'...
unpacking sources
unpacking source archive /nix/store/670vn27gxxrdbrk8lkk4vswh3p1wgjfz-source
source root is source
patching sources
configuring
building
go: contrib.go.opencensus.io/exporter/ocagent@v0.6.0: module lookup disabled by GOPROXY=off
builder for '/nix/store/sybpyyfwa4mrpw1mlf4blqcl1dm53brz-linkerd-2.9.3.drv' failed with exit code 1
error: build of '/nix/store/sybpyyfwa4mrpw1mlf4blqcl1dm53brz-linkerd-2.9.3.drv' failed
```

It seems like go is not happy with the vendored version of that package and is trying to resolve it again
