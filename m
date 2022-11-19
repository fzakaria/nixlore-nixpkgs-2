From: "Steven Kou" <skykinetic@stevenkou.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] jetbrains.gateway: Always use build number as version
Date: Sat, 19 Nov 2022 16:23:45 +0000
Message-ID: <201931.patch.2f17f70a9ac2@nixpkgs.nixlore.dev>
In-Reply-To: <201931@nixpkgs.nixlore.dev>
References: <201931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201931/commits/2f17f70a9ac22048c8a7679fe966fcf58d8881a3
X-GitHub-Login: kouyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

JetBrains is being inconsistent here, might need to revert if
versioning is fixed upstream.
---
 pkgs/applications/editors/jetbrains/update.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/jetbrains/update.py b/pkgs/applications/editors/jetbrains/update.py
index fe57f75c72e1..1c22acf8e747 100755
--- a/pkgs/applications/editors/jetbrains/update.py
+++ b/pkgs/applications/editors/jetbrains/update.py
@@ -64,7 +64,7 @@ def update_product(name, product):
             build = latest_build(channel)
             new_version = build["@version"]
             new_build_number = build["@fullNumber"]
-            if "EAP" not in channel["@name"]:
+            if all(x not in channel["@name"] for x in ["EAP", "Gateway"]):
                 version_or_build_number = new_version
             else:
                 version_or_build_number = new_build_number
