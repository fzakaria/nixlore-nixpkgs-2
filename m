From: "P. R. d. O" <d.ol.rod@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dhallPackages.dhall-cloudformation: init at 0.9.64
Date: Fri, 29 Jul 2022 21:23:17 +0000
Message-ID: <183813.patch.4067563a895e@nixpkgs.nixlore.dev>
In-Reply-To: <183813@nixpkgs.nixlore.dev>
References: <183813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183813/commits/4067563a895e0e8ac5ca87e1b4a2c02909ff6fab
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dhall-modules/dhall-cloudformation.nix         | 14 ++++++++++++++
 pkgs/top-level/dhall-packages.nix                  |  2 ++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/development/dhall-modules/dhall-cloudformation.nix

diff --git a/pkgs/development/dhall-modules/dhall-cloudformation.nix b/pkgs/development/dhall-modules/dhall-cloudformation.nix
new file mode 100644
index 000000000000..e99fbc3b3177
--- /dev/null
+++ b/pkgs/development/dhall-modules/dhall-cloudformation.nix
@@ -0,0 +1,14 @@
+{ buildDhallGitHubPackage, Prelude }:
+
+let
+  version = "0.9.64";
+
+in buildDhallGitHubPackage {
+  name = "cloudformation";
+  owner = "jcouyang";
+  repo = "dhall-aws-cloudformation";
+  rev = version;
+  sha256 = "sha256-EDbMKHORYQOKoSrbErkUnsadDiYfK1ULbFhz3D5AcXc=";
+  file = "package.dhall";
+  dependencies = [ Prelude ];
+}
diff --git a/pkgs/top-level/dhall-packages.nix b/pkgs/top-level/dhall-packages.nix
index 646f2b7e9d39..f43be56c59be 100644
--- a/pkgs/top-level/dhall-packages.nix
+++ b/pkgs/top-level/dhall-packages.nix
@@ -35,6 +35,8 @@ let
 
         lib = import ../development/dhall-modules/lib.nix { inherit lib; };
 
+        dhall-cloudformation = callPackage ../development/dhall-modules/dhall-cloudformation.nix { };
+
         dhall-grafana =
           callPackage ../development/dhall-modules/dhall-grafana.nix { };
 
