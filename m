From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linkerd: mark as broken
Date: Sun, 09 May 2021 21:50:15 +0000
Message-ID: <122341.r655116475@nixpkgs.nixlore.dev>
In-Reply-To: <122341@nixpkgs.nixlore.dev>
References: <122341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122341#pullrequestreview-655116475
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

With ZHF around the corner I think it's a fair thing to do, but I didn't give up yet, still trying to figure why the flying sausage, putting `go generate` makes it resolve vendoring again. I can build it without `go generate` and `tags = prod` but after invoking the CLI it exits with code 1 failing to open the linkerd chart.

For future references, that's what I am trying, not so much different from the issue linked.

```
diff --git a/pkgs/applications/networking/cluster/linkerd/default.nix b/pkgs/applications/networking/cluster/linkerd/default.nix
index 11b62f479c7..e0bf865c464 100644
--- a/pkgs/applications/networking/cluster/linkerd/default.nix
+++ b/pkgs/applications/networking/cluster/linkerd/default.nix
@@ -1,21 +1,36 @@
 { lib, fetchFromGitHub, buildGoModule }:
 
-buildGoModule {
-  pname = "linkerd-unstable";
-  version = "2020-05-01";
+buildGoModule rec {
+  pname = "linkerd";
+  version = "2.9.5";
 
   src = fetchFromGitHub {
     owner = "linkerd";
     repo = "linkerd2";
-    rev = "9e9f3bb1e2aeab8cf20f98f5cad159bbb6f24883";
-    sha256 = "1pvj31wz1klwhcqga1m8kixdqsxwmppp9ix6r3wpp4dwfig45fm0";
+    rev = "stable-${version}";
+    sha256 = "sha256-RsOlMTW71nIBP1ZTCs1XK+YO+RNSDf1zB3wLGE3yfWI=";
   };
 
-  vendorSha256 = "0vls58ld50jca5yn73kvg3lx4z83cc7skky54a90pkbj737y58pz";
+#  preBuild = ''
+#    cd ${src}
+#    go generate ./pkg/charts/static
+#    go generate ./jaeger/static
+#    go generate ./multicluster/static
+#    go generate ./viz/static
+#  '';
 
-  doCheck = false;
+  buildFlagsArray = ''
+    -tags=prod 
+    -ldflags=
+    -s -w
+    -X github.com/linkerd/linkerd2/pkg/version.Version=2.9.5
+  '';
 
-  subPackages = [ "cli/cmd" ];
+  vendorSha256 = "sha256-OlssV6twQUReRLlcgi+jy3NmjnEfTRn++mZX/U5WVLM=";
+
+  doCheck = false; # Why?
+
+  subPackages = [ "cli" ];
 
   meta = with lib; {
     description = "A service mesh for Kubernetes and beyond";
```

Reviewed-by: bryanasdev000 <bryanasdev000@users.noreply.github.com>
