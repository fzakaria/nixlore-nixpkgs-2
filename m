From: "Anurag" <contact.anurag7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] k8sgpt: init at 0.3.5
Date: Fri, 05 May 2023 08:15:12 +0000
Message-ID: <230061.patch.a4c6fca3200a@nixpkgs.nixlore.dev>
In-Reply-To: <230061@nixpkgs.nixlore.dev>
References: <230061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230061/commits/a4c6fca3200aaffd5e96d5770af049bec8c42eb4
X-GitHub-Login: kranurag7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: GitHub <contact.anurag7@gmail.com>

update to 0.3.5

Co-authored-by: Ivan Kovnatsky <75213+ivankovnatsky@users.noreply.github.com>

update sha256 as per 0.3.5

Co-authored-by: Ivan Kovnatsky <75213+ivankovnatsky@users.noreply.github.com>

update vendorhash

Co-authored-by: Ivan Kovnatsky <75213+ivankovnatsky@users.noreply.github.com>

remove extra lines

Co-authored-by: Ivan Kovnatsky <75213+ivankovnatsky@users.noreply.github.com>

add changelog

Co-authored-by: Ivan Kovnatsky <75213+ivankovnatsky@users.noreply.github.com>

update ldflags

Co-authored-by: Ivan Kovnatsky <75213+ivankovnatsky@users.noreply.github.com>

add developer-guy as maintainer for k8sgpt

Signed-off-by: Anurag <contact.anurag7@gmail.com>

update to hash and vendorhash

Signed-off-by: Anurag <contact.anurag7@gmail.com>

fix typo

Co-authored-by: Emily <git@emilylange.de>
---
 .../networking/cluster/k8sgpt/default.nix     | 32 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/applications/networking/cluster/k8sgpt/default.nix

diff --git a/pkgs/applications/networking/cluster/k8sgpt/default.nix b/pkgs/applications/networking/cluster/k8sgpt/default.nix
new file mode 100644
index 000000000000..a723e51d91b7
--- /dev/null
+++ b/pkgs/applications/networking/cluster/k8sgpt/default.nix
@@ -0,0 +1,32 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "k8sgpt";
+  version = "0.3.5";
+
+  src = fetchFromGitHub {
+    owner = "k8sgpt-ai";
+    repo = "k8sgpt";
+    rev = "v${version}";
+    hash = "sha256-AUUcC9S1+83ZlOH/LEG+QXstxpr8949JbqFMF9hIiVE=";
+  };
+
+  vendorHash = "sha256-tXLt18ryxO9Q7E/MJWDlZy1gmxnMauqfcbmRdF9uUt8=";
+
+  CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s" "-w"
+    "-X main.version=v${version}"
+    "-X main.commit=${src.rev}"
+    "-X main.date=1970-01-01-00:00:01"
+  ];
+
+  meta = with lib; {
+    description = "Giving Kubernetes Superpowers to everyone";
+    homepage = "https://k8sgpt.ai";
+    changelog = "https://github.com/k8sgpt-ai/k8sgpt/releases/tag/v${version}";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ developer-guy kranurag7 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 679e3b4beb42..fcd860320b7a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31680,6 +31680,8 @@ with pkgs;
 
   kubelogin-oidc = callPackage ../applications/networking/cluster/kubelogin-oidc { };
 
+  k8sgpt = callPackage ../applications/networking/cluster/k8sgpt { };
+
   k9s = callPackage ../applications/networking/cluster/k9s { };
 
   kubecm = callPackage ../applications/networking/cluster/kubecm { };
