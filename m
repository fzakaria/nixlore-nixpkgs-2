From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/41] add installPhase
Date: Mon, 20 Jun 2022 12:25:48 +0000
Message-ID: <178320.patch.9bb88ab3bbfa@nixpkgs.nixlore.dev>
In-Reply-To: <178320@nixpkgs.nixlore.dev>
References: <178320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178320/commits/9bb88ab3bbfa1e62d64a6a00de674d6eeae5461e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/koreader/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/koreader/default.nix b/pkgs/applications/misc/koreader/default.nix
index 9bd4ffecb027..5f9716310cd9 100644
--- a/pkgs/applications/misc/koreader/default.nix
+++ b/pkgs/applications/misc/koreader/default.nix
@@ -190,7 +190,10 @@ in stdenv.mkDerivation {
   ];
 
   # koreader does not have a separate `make install` target
-  installPhase = fonts.installPhase;
+  installPhase = ''
+    mkdir $out
+    cp -L koreader-emulator-*/koreader/* $out
+    '' + fonts.installPhase;
 
   meta = with lib; {
     homepage = "https://github.com/koreader/koreader";
