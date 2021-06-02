From: "Markus Kowalewski" <markus.kowalewski@fysik.su.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] f2c: add pre/post Hooks to install phase
Date: Wed, 02 Jun 2021 10:47:32 +0000
Message-ID: <125360.patch.992720abb87a@nixpkgs.nixlore.dev>
In-Reply-To: <125360@nixpkgs.nixlore.dev>
References: <125360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125360/commits/992720abb87af24be79475fdf3e9e98ed868d997
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/f2c/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/tools/f2c/default.nix b/pkgs/development/tools/f2c/default.nix
index 5ddf10372657..f235296308fc 100644
--- a/pkgs/development/tools/f2c/default.nix
+++ b/pkgs/development/tools/f2c/default.nix
@@ -12,10 +12,14 @@ stdenv.mkDerivation {
   makeFlags = [ "-f" "makefile.u" ];
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/bin $out/share/man/man1
     install -m755 f2c $out/bin
     install -m755 xsum $out/bin
     install f2c.1t $out/share/man/man1
+
+    runHook postInstall
   '';
 
   meta = with lib; {
