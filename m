From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsForQt5_openssl_1_1: drop
Date: Wed, 02 Nov 2022 05:42:45 +0000
Message-ID: <199111.patch.1f89f9b6ff4b@nixpkgs.nixlore.dev>
In-Reply-To: <199111@nixpkgs.nixlore.dev>
References: <199111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199111/commits/1f89f9b6ff4b12df362900b69a517ba7bb68437c
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 15 ---------------
 1 file changed, 15 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cfc9c087549b..9bcf6eeb0ae4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21862,21 +21862,6 @@ with pkgs;
   qt5 =        qt515;
   libsForQt5 = libsForQt515;
 
-  # TODO: remove once no package needs this anymore or together with OpenSSL 1.1
-  qt5_openssl_1_1 = qt5.overrideScope' (_: super: {
-    qtbase = super.qtbase.override {
-      openssl = openssl_1_1;
-      libmysqlclient = libmysqlclient.override {
-        openssl = openssl_1_1;
-        curl = curl.override { openssl = openssl_1_1; };
-      };
-    };
-  });
-  libsForQt5_openssl_1_1 = import ./qt5-packages.nix {
-    inherit lib pkgs;
-    qt5 = qt5_openssl_1_1;
-  };
-
   # plasma5Packages maps to the Qt5 packages set that is used to build the plasma5 desktop
   plasma5Packages = libsForQt515;
 
