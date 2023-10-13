From: "Dominik Ritter" <dritter03@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains: make update script robust against if no channels exist
Date: Fri, 13 Oct 2023 23:32:30 +0000
Message-ID: <260964.patch.618d0459eb8d@nixpkgs.nixlore.dev>
In-Reply-To: <260964@nixpkgs.nixlore.dev>
References: <260964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260964/commits/618d0459eb8da08d3f36be8e04ed7c38440e5717
X-GitHub-Login: dritter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Weijia Wang <9713184+wegank@users.noreply.github.com>
---
 pkgs/applications/editors/jetbrains/update_ides.py | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/jetbrains/update_ides.py b/pkgs/applications/editors/jetbrains/update_ides.py
index 9008906bde75..c15f6d7f2c3f 100755
--- a/pkgs/applications/editors/jetbrains/update_ides.py
+++ b/pkgs/applications/editors/jetbrains/update_ides.py
@@ -31,6 +31,7 @@ def download_channels():
     return {
         channel["@name"]: channel
         for product in products
+        if "channel" in product
         for channel in one_or_more(product["channel"])
     }
 
