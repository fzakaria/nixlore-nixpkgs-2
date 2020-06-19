From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] tts: fix infinite recursion
Date: Fri, 19 Jun 2020 07:42:01 +0000
Message-ID: <91083.patch.f12fafebb4ce@nixpkgs.nixlore.dev>
In-Reply-To: <91083@nixpkgs.nixlore.dev>
References: <91083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91083/commits/f12fafebb4ce486913bf88ddfa1e635e70fd6f40
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2284f05c9894..917dae1dd3e9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24238,7 +24238,7 @@ in
 
   tremulous = callPackage ../games/tremulous { };
 
-  tts = python3.pkgs.toPythonApplication tts;
+  tts = python3.pkgs.toPythonApplication python3.pkgs.tts;
 
   tuxpaint = callPackage ../games/tuxpaint { };
 
