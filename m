From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] libsForQt.qca-qt5_2_3_2: pin to openssl_1_1
Date: Sun, 28 Aug 2022 13:30:48 +0000
Message-ID: <188631.patch.08ed8cfc65d7@nixpkgs.nixlore.dev>
In-Reply-To: <188631@nixpkgs.nixlore.dev>
References: <188631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188631/commits/08ed8cfc65d70bf19fc2aa46526ed31d013fe978
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/qt5-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
index c4bd055f5738..02735c5b0f46 100644
--- a/pkgs/top-level/qt5-packages.nix
+++ b/pkgs/top-level/qt5-packages.nix
@@ -175,7 +175,9 @@ in (kdeFrameworks // plasmaMobileGear // plasma5 // plasma5.thirdParty // kdeGea
   qca-qt5 = callPackage ../development/libraries/qca-qt5 { };
 
   # Until macOS SDK allows for Qt 5.15, darwin is limited to 2.3.2
-  qca-qt5_2_3_2 = callPackage ../development/libraries/qca-qt5/2.3.2.nix { };
+  qca-qt5_2_3_2 = callPackage ../development/libraries/qca-qt5/2.3.2.nix {
+    openssl = pkgs.openssl_1_1;
+  };
 
   qcoro = callPackage ../development/libraries/qcoro { };
 
