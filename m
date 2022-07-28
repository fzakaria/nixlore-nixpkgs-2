From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mautrix-telegram: override mautrix and asyncpg dependencies
Date: Thu, 28 Jul 2022 23:02:54 +0000
Message-ID: <183519.patch.811fcda82710@nixpkgs.nixlore.dev>
In-Reply-To: <183519@nixpkgs.nixlore.dev>
References: <183519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183519/commits/811fcda8271074aa6a4e64990c49479ef5616bb5
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mautrix-telegram/default.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/servers/mautrix-telegram/default.nix b/pkgs/servers/mautrix-telegram/default.nix
index 2d0ab908cb84..eb6372b12037 100644
--- a/pkgs/servers/mautrix-telegram/default.nix
+++ b/pkgs/servers/mautrix-telegram/default.nix
@@ -5,6 +5,21 @@
 let
   python = python3.override {
     packageOverrides = self: super: {
+      asyncpg = super.asyncpg.overridePythonAttrs (oldAttrs: rec {
+        version = "0.25.0";
+        src = oldAttrs.src.override {
+          inherit version;
+          hash = "sha256-Y/jmppczsoVJfChVRko03mV/LMzSWurutQcYcuk4JUA=";
+        };
+      });
+      mautrix = super.mautrix.overridePythonAttrs (oldAttrs: rec {
+        version = "0.16.3";
+        src = oldAttrs.src.override {
+          inherit (oldAttrs) pname;
+          inherit version;
+          sha256 = "sha256-OpHLh5pCzGooQ5yxAa0+85m/szAafV+l+OfipQcfLtU=";
+        };
+      });
       tulir-telethon = self.telethon.overridePythonAttrs (oldAttrs: rec {
         version = "1.25.0a7";
         pname = "tulir-telethon";
