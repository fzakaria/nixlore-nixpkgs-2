From: "John Soo" <john.soo@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dhall-grafana: init at 0.1.
Date: Sat, 06 Nov 2021 02:16:42 +0000
Message-ID: <144826.patch.bbdba707c26c@nixpkgs.nixlore.dev>
In-Reply-To: <144826@nixpkgs.nixlore.dev>
References: <144826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144826/commits/bbdba707c26c1c94e31d08c870b6d2140ba02d17
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/dhall-modules/dhall-grafana.nix | 11 +++++++++++
 pkgs/top-level/dhall-packages.nix                |  3 +++
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/development/dhall-modules/dhall-grafana.nix

diff --git a/pkgs/development/dhall-modules/dhall-grafana.nix b/pkgs/development/dhall-modules/dhall-grafana.nix
new file mode 100644
index 000000000000..dcb9645f66f9
--- /dev/null
+++ b/pkgs/development/dhall-modules/dhall-grafana.nix
@@ -0,0 +1,11 @@
+{ dhallPackages, buildDhallGitHubPackage }:
+
+buildDhallGitHubPackage {
+  name = "grafana";
+  owner = "weeezes";
+  repo = "dhall-grafana";
+  # 2021-11-05
+  rev = "bf2f8c8ab44682c8cef4fdce2d2f7fbeb0cfe162";
+  sha256 = "0h1l39kj49yvadpbw6jw3mc7qzsmhxlqqpx3cgnr9f063nh73f96";
+  dependencies = [ dhallPackages.Prelude ];
+}
diff --git a/pkgs/top-level/dhall-packages.nix b/pkgs/top-level/dhall-packages.nix
index c1c2c5f0e3bb..229e124617af 100644
--- a/pkgs/top-level/dhall-packages.nix
+++ b/pkgs/top-level/dhall-packages.nix
@@ -26,6 +26,9 @@ let
 
         lib = import ../development/dhall-modules/lib.nix { inherit lib; };
 
+        dhall-grafana =
+          callPackage ../development/dhall-modules/dhall-grafana.nix { };
+
         dhall-kubernetes =
           callPackage ../development/dhall-modules/dhall-kubernetes.nix { };
 
