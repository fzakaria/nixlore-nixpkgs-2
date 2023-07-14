From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] bitw: init at unstable-2023-04-08
Date: Fri, 14 Jul 2023 21:51:20 +0000
Message-ID: <243544.patch.38edd747b005@nixpkgs.nixlore.dev>
In-Reply-To: <243544@nixpkgs.nixlore.dev>
References: <243544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243544/commits/38edd747b00550a7a9edc861e1bb9597967df11a
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/bitw/default.nix | 24 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/tools/security/bitw/default.nix

diff --git a/pkgs/tools/security/bitw/default.nix b/pkgs/tools/security/bitw/default.nix
new file mode 100644
index 000000000000..ca209182e376
--- /dev/null
+++ b/pkgs/tools/security/bitw/default.nix
@@ -0,0 +1,24 @@
+{ fetchFromGitHub, buildGoModule, lib }:
+buildGoModule rec {
+  pname = "bitw";
+  version = "unstable-2023-04-08";
+
+  vendorHash = "sha256-L6kHDZt0+QMC9BCBgh0CMyfD1lCb8ymq1sl4QqoCGH0=";
+
+  # Requires connection to bitwarden.com.
+  doCheck = false;
+
+  src = fetchFromGitHub {
+    owner = "mvdan";
+    repo = "bitw";
+    rev = "b6162395999b253c7ddff7d3a40b380a4a373ec7";
+    sha256 = "0fglyw5gidybzyjlqi255yqrgdx1dp1a4jb5in4gfa9p87gd6nvm";
+  };
+
+  meta = with lib; {
+    homepage = "https://github.com/mvdan/bitw";
+    description = "Bitwarden client implementing the freedesktop secrets API";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ lheckemann ma27 hexa raitobezarius ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fdeaa125e6f7..35655df46d8d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3244,6 +3244,8 @@ with pkgs;
 
   biscuit-cli = callPackage ../tools/security/biscuit-cli { };
 
+  bitw = callPackage ../tools/security/bitw { };
+
   bitwarden = callPackage ../tools/security/bitwarden { };
 
   inherit (nodePackages) bitwarden-cli;
