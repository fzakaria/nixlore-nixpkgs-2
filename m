From: "Ulrik Strid" <ulrik.strid@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] material-kwin-decorations: disable -Werror
Date: Tue, 13 Dec 2022 14:56:00 +0000
Message-ID: <205921.patch.85ef2ebb5c3d@nixpkgs.nixlore.dev>
In-Reply-To: <205921@nixpkgs.nixlore.dev>
References: <205921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205921/commits/85ef2ebb5c3df0b4ec3ef9a0ff4036f71f6bef16
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The code is incompatible with latest kde-frameworks
---
 pkgs/data/themes/material-kwin-decoration/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/data/themes/material-kwin-decoration/default.nix b/pkgs/data/themes/material-kwin-decoration/default.nix
index 463f86111ee9..9cfe5e76d02e 100644
--- a/pkgs/data/themes/material-kwin-decoration/default.nix
+++ b/pkgs/data/themes/material-kwin-decoration/default.nix
@@ -26,6 +26,12 @@ mkDerivation rec {
     sha256 = "sha256-n+yUmBUrkS+06qLnzl2P6CTQZZbDtJLy+2mDPCcQz9M=";
   };
 
+  # Remove -Werror since it uses deprecated methods
+  postPatch = ''
+    substituteInPlace ./CMakeLists.txt \
+      --replace "add_definitions (-Wall -Werror)" "add_definitions (-Wall)"
+  '';
+
   nativeBuildInputs = [ cmake extra-cmake-modules ];
 
   buildInputs = [
