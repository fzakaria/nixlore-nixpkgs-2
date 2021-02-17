From: "ldesgoui" <ldesgoui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linkerd-unstable contains no binary
Date: Wed, 17 Feb 2021 00:08:34 +0000
Message-ID: <113218.c780199429@nixpkgs.nixlore.dev>
In-Reply-To: <113218@nixpkgs.nixlore.dev>
References: <113218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113218#issuecomment-780199429
X-GitHub-Login: ldesgoui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works better (removed `mod=readonly` in `go generate`)

```diff
diff --git a/pkgs/applications/networking/cluster/linkerd/default.nix b/pkgs/applications/networking/cluster/linkerd/default.nix
index 63e4e59ff45..36a7235c49f 100644
--- a/pkgs/applications/networking/cluster/linkerd/default.nix
+++ b/pkgs/applications/networking/cluster/linkerd/default.nix
@@ -1,21 +1,32 @@
 { stdenv, fetchFromGitHub, buildGoModule }:
-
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
+  vendorSha256 = "0fy0vbr0b7ivrxjz0gd9d6ds79qjq95n3jz4vkxnvhgcj9gjfzq5";
+
+  preBuild = ''
+    go generate ./pkg/charts/static
+    go generate ./jaeger/static
+    go generate ./multicluster/static
+    go generate ./viz/static
+  '';
+
+  buildFlagsArray = [ "-tags=prod" ];
 
   doCheck = false;
 
-  subPackages = [ "cli/cmd" ];
+  subPackages = [ "cli" ];
 
   meta = with stdenv.lib; {
     description = "A service mesh for Kubernetes and beyond";
```

Still failing:

```
FATA[0000] open github.com/linkerd/linkerd2/charts: no such file or directory
exit status 1
pkg/charts/static/templates.go:1: running "go": exit status 1
```

Trying to compile [this file](https://github.com/linkerd/linkerd2/blob/main/pkg/charts/static/templates.go), which it should not, because I've added the prod tag to the build.
