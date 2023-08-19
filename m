From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] girara: add zathura as reverse dependency to passthru.tests
Date: Sat, 19 Aug 2023 08:04:03 +0000
Message-ID: <250133.patch.530c3a2d7771@nixpkgs.nixlore.dev>
In-Reply-To: <250133@nixpkgs.nixlore.dev>
References: <250133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250133/commits/530c3a2d77710135212f41aa9407b2d642b167f1
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/girara/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/misc/girara/default.nix b/pkgs/applications/misc/girara/default.nix
index 27b467fafd19..389359e0cd07 100644
--- a/pkgs/applications/misc/girara/default.nix
+++ b/pkgs/applications/misc/girara/default.nix
@@ -13,6 +13,7 @@
 , libiconv
 , json-glib
 , libintl
+, zathura
 }:
 
 stdenv.mkDerivation rec {
@@ -68,6 +69,10 @@ stdenv.mkDerivation rec {
       meson test --print-errorlogs
   '';
 
+  passthru.tests = {
+    inherit zathura;
+  };
+
   meta = with lib; {
     homepage = "https://git.pwmt.org/pwmt/girara";
     description = "User interface library";
