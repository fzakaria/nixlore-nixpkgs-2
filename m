From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] offpunk: Add passthru.tests.version
Date: Thu, 04 Aug 2022 11:46:36 +0000
Message-ID: <185128.patch.ff6a0037d96b@nixpkgs.nixlore.dev>
In-Reply-To: <185128@nixpkgs.nixlore.dev>
References: <185128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185128/commits/ff6a0037d96b3f3cf864aeac8422bea6bb603f5a
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/offpunk/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/networking/browsers/offpunk/default.nix b/pkgs/applications/networking/browsers/offpunk/default.nix
index c06e2f5e12ac..c3a44a6dbbe3 100644
--- a/pkgs/applications/networking/browsers/offpunk/default.nix
+++ b/pkgs/applications/networking/browsers/offpunk/default.nix
@@ -6,6 +6,7 @@
   offpunk,
   python3,
   stdenv,
+  testVersion,
   timg,
   xdg-utils,
   xsel,
@@ -54,6 +55,8 @@ stdenv.mkDerivation (finalAttrs: {
    runHook postInstall
   '';
 
+  passthru.tests.version = testVersion { package = offpunk; };
+
   meta = with lib; {
     description = "An Offline-First browser for the smolnet ";
     homepage = "https://notabug.org/ploum/offpunk";
