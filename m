From: "Aroun Olorin" <zahrun@murena.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] dontunpack
Date: Sat, 01 Apr 2023 05:00:38 +0000
Message-ID: <224169.patch.2140fb529ce7@nixpkgs.nixlore.dev>
In-Reply-To: <224169@nixpkgs.nixlore.dev>
References: <224169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224169/commits/2140fb529ce71134e9375b900efd5d916d2cccca
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/anylogic/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/logic/anylogic/default.nix b/pkgs/applications/science/logic/anylogic/default.nix
index b3a76fa15a0e..71c98759edec 100644
--- a/pkgs/applications/science/logic/anylogic/default.nix
+++ b/pkgs/applications/science/logic/anylogic/default.nix
@@ -26,9 +26,10 @@ in
     };
 
     nativeBuildInputs = [ copyDesktopItems ];
-    buildInputs = [steam-run];
+    buildInputs = [ steam-run ];
+
+    dontUnpack = true;
 
-    unpackPhase = ":";
     installPhase = ''
       runHook preInstall
       tail -n +374 $src > anylogic_extracted.tgz
