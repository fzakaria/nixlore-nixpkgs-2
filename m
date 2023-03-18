From: "Stefan Junker" <mail@stefanjunker.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix(banana-accounting): add wrapGAppsHook
Date: Sat, 18 Mar 2023 10:54:02 +0000
Message-ID: <221820.patch.a35966197525@nixpkgs.nixlore.dev>
In-Reply-To: <221820@nixpkgs.nixlore.dev>
References: <221820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221820/commits/a35966197525ca349f94b891a9076308f5f3fc38
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

without this, i get the following error when i click a button that
invokes a file chooser:

```
(bananaplus:87969): GLib-GIO-ERROR **: 11:58:06.704: Settings schema 'org.gtk.Settings.FileChooser' is not installed
[1]    87969 trace trap (core dumped)  nix shell --impure .#banana-accounting --command bananaplus
```
---
 pkgs/applications/office/banana-accounting/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/office/banana-accounting/default.nix b/pkgs/applications/office/banana-accounting/default.nix
index f00d22457202..e1c5f7fdeb40 100644
--- a/pkgs/applications/office/banana-accounting/default.nix
+++ b/pkgs/applications/office/banana-accounting/default.nix
@@ -10,6 +10,7 @@
 , lib
 , stdenv
 , libgcrypt
+, wrapGAppsHook
 }:
 
 stdenv.mkDerivation {
@@ -39,6 +40,7 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [
     autoPatchelfHook
+    wrapGAppsHook
   ];
 
   installPhase = ''
