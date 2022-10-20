From: "Naveen Kumar" <naveenkumarsangi@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains/update.py: Fix products with missing channels
Date: Thu, 20 Oct 2022 02:08:41 +0000
Message-ID: <196857.patch.f342a0592dce@nixpkgs.nixlore.dev>
In-Reply-To: <196857@nixpkgs.nixlore.dev>
References: <196857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196857/commits/f342a0592dce3b7dc6869707ade5f93e634707b6
X-GitHub-Login: naveenkumarsangi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/jetbrains/update.py | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/jetbrains/update.py b/pkgs/applications/editors/jetbrains/update.py
index fe57f75c72e1..22dad89fb569 100755
--- a/pkgs/applications/editors/jetbrains/update.py
+++ b/pkgs/applications/editors/jetbrains/update.py
@@ -24,6 +24,7 @@ def download_channels():
     updates_response.raise_for_status()
     root = xmltodict.parse(updates_response.text)
     products = root["products"]["product"]
+    products = [product for product in products if "channel" in product]
     return {
         channel["@name"]: channel
         for product in products
