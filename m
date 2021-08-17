From: "Kranium Gikos Mendoza" <kranium@gikos.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] samba: fix build hanging on armv7l configure phase
Date: Tue, 17 Aug 2021 06:54:57 +0000
Message-ID: <134403.patch.c6f73e4badf4@nixpkgs.nixlore.dev>
In-Reply-To: <134403@nixpkgs.nixlore.dev>
References: <134403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134403/commits/c6f73e4badf4429e9f25340db3c86ea7acf1c4a5
X-GitHub-Login: womfoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/samba/4.x.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
index eb03ea3ef6e1..d75b204db293 100644
--- a/pkgs/servers/samba/4.x.nix
+++ b/pkgs/servers/samba/4.x.nix
@@ -139,6 +139,9 @@ stdenv.mkDerivation rec {
     ++ optional (!enablePam) "--without-pam"
     ++ optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
     "--bundled-libraries=!asn1_compile,!compile_et"
+  ] ++ optional stdenv.isAarch32 [
+    # https://bugs.gentoo.org/683148
+    "--jobs 1"
   ];
 
   # python-config from build Python gives incorrect values when cross-compiling.
