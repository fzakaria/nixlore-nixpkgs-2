From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/44] kdoctools, kapidox: Remove out of top-level scope
Date: Tue, 13 Oct 2020 17:00:18 +0000
Message-ID: <100428.patch.32344431997b@nixpkgs.nixlore.dev>
In-Reply-To: <100428@nixpkgs.nixlore.dev>
References: <100428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100428/commits/32344431997b89b464096f8a18409c88f5db9b73
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They do depend on qt5, and putting them in top level scope could cause
qt5 incompatibilities errors.

(cherry picked from commit 6b6f6808318d4a445870048d1175fcb55b1b69aa)
---
 pkgs/top-level/all-packages.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e39efe7c68a9..fcab22e3ded6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10718,7 +10718,7 @@ in
   };
 
   # Does not actually depend on Qt 5
-  inherit (kdeFrameworks) extra-cmake-modules kapidox;
+  inherit (kdeFrameworks) extra-cmake-modules;
 
   coccinelle = callPackage ../development/tools/misc/coccinelle {
     ocamlPackages = ocaml-ng.ocamlPackages_4_05;
@@ -14896,7 +14896,8 @@ in
       kunitconversion kwallet kwayland kwidgetsaddons kwindowsystem kxmlgui
       kxmlrpcclient modemmanager-qt networkmanager-qt plasma-framework prison
       qqc2-desktop-style solid sonnet syntax-highlighting syndication
-      threadweaver kirigami2 kholidays kpurpose kcontacts kquickcharts;
+      threadweaver kirigami2 kholidays kpurpose kcontacts kquickcharts
+      kapidox;
 
     ### KDE PLASMA 5
 
