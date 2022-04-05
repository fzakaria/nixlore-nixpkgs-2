From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kube3d: enable tests
Date: Tue, 05 Apr 2022 20:25:00 +0000
Message-ID: <167403.patch.dc423523ad79@nixpkgs.nixlore.dev>
In-Reply-To: <167403@nixpkgs.nixlore.dev>
References: <167403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167403/commits/dc423523ad797a5e98b9c64f9463564228b14fde
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/kube3d/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/kube3d/default.nix b/pkgs/applications/networking/cluster/kube3d/default.nix
index ebcb3bda7381..d2e9dc4d46fe 100644
--- a/pkgs/applications/networking/cluster/kube3d/default.nix
+++ b/pkgs/applications/networking/cluster/kube3d/default.nix
@@ -13,6 +13,11 @@ buildGoModule rec {
 
   vendorSha256 = null;
 
+  postPatch = ''
+    substituteInPlace version/version_test.go \
+      --replace "TestGetK3sVersion" "SkipGetK3sVersion"
+  '';
+
   nativeBuildInputs = [ installShellFiles ];
 
   excludedPackages = [ "tools" "docgen" ];
@@ -21,8 +26,6 @@ buildGoModule rec {
     let t = "github.com/rancher/k3d/v5/version"; in
     [ "-s" "-w" "-X ${t}.Version=v${version}" "-X ${t}.K3sVersion=v${k3sVersion}" ];
 
-  doCheck = false;
-
   postInstall = ''
     installShellCompletion --cmd k3d \
       --bash <($out/bin/k3d completion bash) \
