From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fx: 20.0.2 -> 22.0.10
Date: Wed, 27 Apr 2022 21:43:18 +0000
Message-ID: <170681.patch.8d8f0eafdeec@nixpkgs.nixlore.dev>
In-Reply-To: <170681@nixpkgs.nixlore.dev>
References: <170681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170681/commits/8d8f0eafdeece480db9f8078e913b17ccf4209ae
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/antonmedv/fx/releases/tag/21.0.0
> This is the first version of fx implemented in go.

https://github.com/antonmedv/fx/releases/tag/22.0.0
---
 pkgs/development/tools/fx/default.nix | 22 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 +-
 2 files changed, 23 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/tools/fx/default.nix

diff --git a/pkgs/development/tools/fx/default.nix b/pkgs/development/tools/fx/default.nix
new file mode 100644
index 000000000000..d3ae227ca260
--- /dev/null
+++ b/pkgs/development/tools/fx/default.nix
@@ -0,0 +1,22 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "fx";
+  version = "22.0.10";
+
+  src = fetchFromGitHub {
+    owner = "antonmedv";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-BoWb27sRqcYHSLhUvjRIRIkcj90FitpbrH2R3VHsRyI=";
+  };
+
+  vendorSha256 = "sha256-ZDPRKrum2tnhscZxLzslezYs/hOOtHwAORrAWoQhXbs=";
+
+  meta = with lib; {
+    description = "Terminal JSON viewer";
+    homepage = "https://github.com/antonmedv/fx";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8e1bda3c0e95..d782086f6527 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3474,7 +3474,7 @@ with pkgs;
 
   futhark = haskell.lib.compose.justStaticExecutables haskellPackages.futhark;
 
-  inherit (nodePackages) fx;
+  fx = callPackage ../development/tools/fx { };
 
   tllist = callPackage ../development/libraries/tllist { };
 
