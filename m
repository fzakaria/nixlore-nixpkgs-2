From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] focuswriter: added qtwayland and wrapped application
Date: Sun, 03 Sep 2023 12:29:34 +0000
Message-ID: <253111.patch.4769537b2696@nixpkgs.nixlore.dev>
In-Reply-To: <253111@nixpkgs.nixlore.dev>
References: <253111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253111/commits/4769537b2696d552d208a2515686c096f14e44ec
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/focuswriter/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/focuswriter/default.nix b/pkgs/applications/editors/focuswriter/default.nix
index 025f42d4113a9..de008a54513ad 100644
--- a/pkgs/applications/editors/focuswriter/default.nix
+++ b/pkgs/applications/editors/focuswriter/default.nix
@@ -8,6 +8,8 @@
 , qtmultimedia
 , qttools
 , qt5compat
+, qtwayland
+, wrapQtAppsHook
 }:
 
 stdenv.mkDerivation rec {
@@ -21,10 +23,8 @@ stdenv.mkDerivation rec {
     hash = "sha256-6wvTlC/NCCcN2jpwqtoOsCln3ViY/vj7NpMsbYHBGiI=";
   };
 
-  nativeBuildInputs = [ pkg-config cmake qttools ];
-  buildInputs = [ hunspell qtbase qtmultimedia qt5compat ];
-
-  dontWrapQtApps = true;
+  nativeBuildInputs = [ pkg-config cmake qttools wrapQtAppsHook ];
+  buildInputs = [ hunspell qtbase qtmultimedia qt5compat qtwayland ];
 
   installFlags = [ "INSTALL_ROOT=$(out)" ];
 
