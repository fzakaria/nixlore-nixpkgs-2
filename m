From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/upki: setup intermediate fetching
Date: Sun, 13 Dec 2026 06:44:16 +0000
Message-ID: <601715.patch.94b83102885d@nixpkgs.nixlore.dev>
In-Reply-To: <601715@nixpkgs.nixlore.dev>
References: <601715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601715/commits/94b83102885d9d6e5edac7ea0a05f8516a6ce2c8
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/upki.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/upki.nix b/nixos/modules/programs/upki.nix
index 8f18925adeab..564c94c57b22 100644
--- a/nixos/modules/programs/upki.nix
+++ b/nixos/modules/programs/upki.nix
@@ -30,6 +30,7 @@ in
         {
           cache-dir = "/var/cache/upki";
           revocation.fetch-url = "https://upki.rustls.dev/revocation/";
+          intermediates.fetch-url = "https://upki.rustls.dev/intermediates/";
         }
       '';
     };
@@ -43,6 +44,7 @@ in
     services.upki.settings = {
       cache-dir = lib.mkDefault "/var/cache/upki";
       revocation.fetch-url = lib.mkDefault "https://upki.rustls.dev/revocation/";
+      intermediates.fetch-url = lib.mkDefault "https://upki.rustls.dev/intermediates/";
     };
 
     users.users.upki = {
@@ -64,7 +66,7 @@ in
         User = "upki";
         Group = "upki";
         ConfigurationDirectory = "upki";
-        CacheDirectory = "upki/revocation";
+        CacheDirectory = "upki";
         CacheDirectoryMode = "0755";
         UMask = "0022";
 
