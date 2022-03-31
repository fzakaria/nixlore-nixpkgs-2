From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/22] owncast: enable, fix installCheckPhase
Date: Thu, 31 Mar 2022 23:20:50 +0000
Message-ID: <166730.patch.803fbd19c7d7@nixpkgs.nixlore.dev>
In-Reply-To: <166730@nixpkgs.nixlore.dev>
References: <166730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166730/commits/803fbd19c7d745fd7cf93d43f6089bae0116c048
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set doInstallCheck so it runs at all, and fixup hooks for install check not normal check
---
 pkgs/servers/owncast/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/owncast/default.nix b/pkgs/servers/owncast/default.nix
index 774f51bc0f63..81360d65d7ee 100644
--- a/pkgs/servers/owncast/default.nix
+++ b/pkgs/servers/owncast/default.nix
@@ -39,10 +39,12 @@ buildGoModule rec {
       --prefix PATH : ${lib.makeBinPath [ bash which ffmpeg ]}
   '';
 
+  doInstallCheck = true;
+
   installCheckPhase = ''
-    runHook preCheck
+    runHook preInstallCheck
     $out/bin/owncast --help
-    runHook postCheck
+    runHook postInstallCheck
   '';
 
   passthru.tests.owncast = nixosTests.testOwncast;
