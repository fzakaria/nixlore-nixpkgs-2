From: "koralowiec" <36413794+koralowiec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubectl-klock: init at 0.3.1
Date: Sun, 06 Aug 2023 12:48:49 +0000
Message-ID: <247504.patch.33bbff01ac51@nixpkgs.nixlore.dev>
In-Reply-To: <247504@nixpkgs.nixlore.dev>
References: <247504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247504/commits/33bbff01ac5124151f4f9a9aa658cc08c3f5939c
X-GitHub-Login: koralowiec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cluster/kubectl-klock/default.nix         | 23 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/applications/networking/cluster/kubectl-klock/default.nix

diff --git a/pkgs/applications/networking/cluster/kubectl-klock/default.nix b/pkgs/applications/networking/cluster/kubectl-klock/default.nix
new file mode 100644
index 000000000000..90a65cb68796
--- /dev/null
+++ b/pkgs/applications/networking/cluster/kubectl-klock/default.nix
@@ -0,0 +1,23 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "kubectl-klock";
+  version = "0.3.1";
+
+  src = fetchFromGitHub {
+    owner = "jilleJr";
+    repo = "kubectl-klock";
+    rev = "v${version}";
+    hash = "sha256-zOdi2QUVvRPPiI22bm7Z5OeShslysjcnvkhroOjbZrU=";
+  };
+
+  vendorHash = "sha256-r4oAmD/7CXYiWEWR/FC/Ab0LNxehWv6oCWjQ/fGU2rU=";
+
+  meta = with lib; {
+    description = "A kubectl plugin to render the kubectl get pods --watch output in a much more readable fashion.";
+    homepage = "https://github.com/jilleJr/kubectl-klock";
+    changelog = "https://github.com/jilleJr/kubectl-klock/releases/tag/v${version}";
+    license = licenses.gpl3Only;
+    maintainers = [ maintainers.koralowiec ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9e332ce77927..3838ce25f1d9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32873,6 +32873,8 @@ with pkgs;
 
   kubectl-images = callPackage ../applications/networking/cluster/kubectl-images { };
 
+  kubectl-klock = callPackage ../applications/networking/cluster/kubectl-klock { };
+
   kubectl-ktop = callPackage ../applications/networking/cluster/kubectl-ktop { };
 
   kubectl-node-shell = callPackage ../applications/networking/cluster/kubectl-node-shell { };
