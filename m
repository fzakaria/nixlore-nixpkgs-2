From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onmetal-image: unstable-2022-09-28 -> 0.1.1
Date: Wed, 24 May 2023 02:23:34 +0000
Message-ID: <233722.patch.2e824d9b9679@nixpkgs.nixlore.dev>
In-Reply-To: <233722@nixpkgs.nixlore.dev>
References: <233722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233722/commits/2e824d9b967914e8667251c444e13465b7a892b3
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/onmetal-image/default.nix   | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/pkgs/tools/virtualization/onmetal-image/default.nix b/pkgs/tools/virtualization/onmetal-image/default.nix
index 7ae6c6f89e09..b004f04a2584 100644
--- a/pkgs/tools/virtualization/onmetal-image/default.nix
+++ b/pkgs/tools/virtualization/onmetal-image/default.nix
@@ -6,18 +6,16 @@
 
 buildGoModule rec {
   pname = "onmetal-image";
-  version = "unstable-2022-09-28";
+  version = "0.1.1";
 
   src = fetchFromGitHub {
     owner = "onmetal";
     repo = "onmetal-image";
-    rev = "26f6ac2607e1cac19c35fac94aa8cd963b19628a";
-    sha256 = "sha256-ITUm7CEaz8X7LhArGJXk4YKQcX+kOvju6Go+fGfFOcw=";
+    rev = "v${version}";
+    hash = "sha256-KvOBvAIE9V2bj5prdcc8G5ifHsvybHBCYWrI4fWtdvE=";
   };
 
-  vendorSha256 = "sha256-ISDNqXoJEYy6kfCZGqHoie0jMOw9bgjYGHqBGx6mymc=";
-
-  subPackages = [ "cmd" ];
+  vendorHash = "sha256-aCL8hLcBnIs5BJM7opIwcOLvOS3uL9mYXs1vOAMlX/M=";
 
   nativeBuildInputs = [
     installShellFiles
@@ -26,10 +24,10 @@ buildGoModule rec {
   postInstall = ''
     mv $out/bin/cmd $out/bin/onmetal-image
 
-   installShellCompletion --cmd onmetal-image \
-     --bash <($out/bin/onmetal-image completion bash) \
-     --fish <($out/bin/onmetal-image completion fish) \
-     --zsh <($out/bin/onmetal-image completion zsh)
+    installShellCompletion --cmd onmetal-image \
+      --bash <($out/bin/onmetal-image completion bash) \
+      --fish <($out/bin/onmetal-image completion fish) \
+      --zsh <($out/bin/onmetal-image completion zsh)
   '';
 
   meta = with lib; {
