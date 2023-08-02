From: =?utf-8?q?Fr=C3=A9d=C3=A9ric_Christ?= <frederic.christ@secunet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] mautrix-whatsapp: Add postgres options to example
Date: Wed, 02 Aug 2023 19:41:10 +0000
Message-ID: <246842.patch.01733304267d@nixpkgs.nixlore.dev>
In-Reply-To: <246842@nixpkgs.nixlore.dev>
References: <246842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246842/commits/01733304267d0840bccf34bd5a6a39c16448b0ed
X-GitHub-Login: frederictobiasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/matrix/mautrix-whatsapp.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/matrix/mautrix-whatsapp.nix b/nixos/modules/services/matrix/mautrix-whatsapp.nix
index 1a959bc96e9d..366634d9fcc8 100644
--- a/nixos/modules/services/matrix/mautrix-whatsapp.nix
+++ b/nixos/modules/services/matrix/mautrix-whatsapp.nix
@@ -67,6 +67,10 @@ in {
       example = {
         settings = {
           homeserver.address = "https://matrix.myhomeserver.org";
+          appservice.database = {
+            type = "postgres";
+            uri = "postgresql:///mautrix_whatsapp?host=/run/postgresql";
+          };
           bridge.permissions = {
             "@admin:myhomeserver.org" = "admin";
           };
