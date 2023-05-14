From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snac2: build on darwin
Date: Sun, 14 May 2023 08:59:10 +0000
Message-ID: <231811.patch.f56ad9d7deab@nixpkgs.nixlore.dev>
In-Reply-To: <231811@nixpkgs.nixlore.dev>
References: <231811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231811/commits/f56ad9d7deab2075e95a66e893b0673299794bb3
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/snac2/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/snac2/default.nix b/pkgs/servers/snac2/default.nix
index 13e169485509..f190cda238ad 100644
--- a/pkgs/servers/snac2/default.nix
+++ b/pkgs/servers/snac2/default.nix
@@ -24,6 +24,11 @@ stdenv.mkDerivation rec {
 
   makeFlags = [ "PREFIX=$(out)" ];
 
+  env.NIX_CFLAGS_COMPILE = toString (lib.optionals stdenv.isDarwin [
+    "-Dst_mtim=st_mtimespec"
+    "-Dst_ctim=st_ctimespec"
+  ]);
+
   passthru = {
     tests.version = testers.testVersion {
       package = snac2;
@@ -38,7 +43,7 @@ stdenv.mkDerivation rec {
     changelog = "https://codeberg.org/grunfink/snac2/src/tag/${version}/RELEASE_NOTES.md";
     license = licenses.mit;
     maintainers = with maintainers; [ misuzu ];
-    platforms = platforms.linux;
+    platforms = platforms.unix;
     mainProgram = "snac";
   };
 }
