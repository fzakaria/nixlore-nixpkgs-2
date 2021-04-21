From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] controller-tools: init at 0.5.0
Date: Wed, 21 Apr 2021 10:07:27 +0000
Message-ID: <120042.patch.a31d2a5b766c@nixpkgs.nixlore.dev>
In-Reply-To: <120042@nixpkgs.nixlore.dev>
References: <120042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120042/commits/a31d2a5b766c2c7796a3374595e5bb9a65e531fc
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/controller-tools/default.nix        | 25 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/tools/controller-tools/default.nix

diff --git a/pkgs/development/tools/controller-tools/default.nix b/pkgs/development/tools/controller-tools/default.nix
new file mode 100644
index 000000000000..1c5d382ac23d
--- /dev/null
+++ b/pkgs/development/tools/controller-tools/default.nix
@@ -0,0 +1,25 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "controller-tools";
+  version = "0.5.0";
+
+  src = fetchFromGitHub {
+    owner = "kubernetes-sigs";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-eAt9LaFtnRlk6L0m6ubXUVY8CsIsiHY4pxCFU7KkNpk=";
+  };
+
+  vendorSha256 = "sha256-R48IRSmDgESnYIhWINu6yMSwKF25CqgdYHzfzUbjmrU=";
+
+  meta = with lib; {
+    description = "Tools to use with the kubernetes-sigs controller-runtime libraries";
+    longDescription = ''
+      The Kubernetes controller-tools Project is a set of go libraries for building Controllers.
+    '';
+    homepage = "https://github.com/kubernetes-sigs/controller-tools";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ raboof ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3b7831d87960..92984d45f6b8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12701,6 +12701,8 @@ in
 
   kustomize-sops = callPackage ../development/tools/kustomize/kustomize-sops.nix { };
 
+  controller-tools = callPackage ../development/tools/controller-tools { };
+
   ktlint = callPackage ../development/tools/ktlint { };
 
   kythe = callPackage ../development/tools/kythe { };
