From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.public-inbox: extend sleep
Date: Sun, 28 May 2023 17:46:41 +0000
Message-ID: <234655.patch.34e7e32b72ba@nixpkgs.nixlore.dev>
In-Reply-To: <234655@nixpkgs.nixlore.dev>
References: <234655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234655/commits/34e7e32b72bac76c418bf8b13262e2bed786861c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

5 seconds isn't reliably enough here on my system.

(cherry picked from commit ad31856bd90ca84443b706d4ed37763b254b4c77)
---
 nixos/tests/public-inbox.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/public-inbox.nix b/nixos/tests/public-inbox.nix
index 7de40400fcbf..232a688e221d 100644
--- a/nixos/tests/public-inbox.nix
+++ b/nixos/tests/public-inbox.nix
@@ -201,7 +201,7 @@ in
 
       This is a testing mail.
     ''}")
-    machine.sleep(5)
+    machine.sleep(10)
     machine.succeed("curl -L 'https://machine.${domain}/inbox/repo1/repo1@root-1/T/#u' | grep 'This is a testing mail.'")
 
     # Read a mail through public-inbox-imapd
