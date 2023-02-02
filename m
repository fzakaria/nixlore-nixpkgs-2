From: "Abhishek Adhikari" <abhiayush23@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Added meta and license to elasticsearch8
Date: Thu, 02 Feb 2023 13:19:35 +0000
Message-ID: <214182.patch.e47bb173e002@nixpkgs.nixlore.dev>
In-Reply-To: <214182@nixpkgs.nixlore.dev>
References: <214182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214182/commits/e47bb173e002c38abd775df39311d3b0965c9914
X-GitHub-Login: sith-lord-vader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/search/elasticsearch/8.x.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/servers/search/elasticsearch/8.x.nix b/pkgs/servers/search/elasticsearch/8.x.nix
index a80e60d1ee47..258f29d2a426 100644
--- a/pkgs/servers/search/elasticsearch/8.x.nix
+++ b/pkgs/servers/search/elasticsearch/8.x.nix
@@ -67,5 +67,12 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "Open Source, Distributed, RESTful Search Engine";
+    sourceProvenance = with lib.sourceTypes; [
+      binaryBytecode
+      binaryNativeCode
+    ];
+    license = licenses.elastic;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ apeschar basvandijk ];
   };
 }
