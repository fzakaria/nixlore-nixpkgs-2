From: "Malte Brandy" <malte.brandy@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/31] haskellPackages: Deactivate build for packages broken by relying on webkitqt
Date: Sun, 09 May 2021 01:43:05 +0000
Message-ID: <122286.patch.50946891ce8a@nixpkgs.nixlore.dev>
In-Reply-To: <122286@nixpkgs.nixlore.dev>
References: <122286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122286/commits/50946891ce8a0dae66a6fcbe8b2bd222fe57d452
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-hackage2nix/main.yaml  | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 6149ff514a77..b8687e76d396 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -360,11 +360,18 @@ dont-distribute-packages:
   - yices-easy
   - yices-painless
 
-  # These packages don‘t build because they use removed webkitgtk24x-gtk3.
+  # These packages don‘t build because they use deprecated webkit versions.
+  - diagrams-hsqml
   - dialog
   - ghcjs-dom-webkit
   - gi-webkit
   - hs-mesos
+  - hsqml
+  - hsqml-datamodel
+  - hsqml-demo-manic
+  - hsqml-demo-notes
+  - hsqml-demo-samples
+  - hstorchat
   - jsaddle-webkitgtk
   - jsc
   - lambdacat
