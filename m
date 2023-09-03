From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/mautrix-whatsapp: log to the journal only
Date: Sun, 03 Sep 2023 23:15:05 +0000
Message-ID: <253196.patch.4fb8212162e1@nixpkgs.nixlore.dev>
In-Reply-To: <253196@nixpkgs.nixlore.dev>
References: <253196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253196/commits/4fb8212162e1e90489412ab2ddabe6fcfdcce341
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Logging outside the journal requires to manually clean/rotate the logs
and is quite surprising behavior: it should not be the default.
---
 .../modules/services/matrix/mautrix-whatsapp.nix  | 15 +++++----------
 1 file changed, 5 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/matrix/mautrix-whatsapp.nix b/nixos/modules/services/matrix/mautrix-whatsapp.nix
index 7e568733b7b7d..c4dc482134956 100644
--- a/nixos/modules/services/matrix/mautrix-whatsapp.nix
+++ b/nixos/modules/services/matrix/mautrix-whatsapp.nix
@@ -37,16 +37,11 @@
     };
     logging = {
       min_level = "info";
-      writers = [
-        {
-          type = "stdout";
-          format = "pretty-colored";
-        }
-        {
-          type = "file";
-          format = "json";
-        }
-      ];
+      writers = lib.singleton {
+        type = "stdout";
+        format = "pretty-colored";
+        time_format = " ";
+      };
     };
   };
 
