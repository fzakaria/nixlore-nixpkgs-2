From: "Yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "jetbrains.gateway: Always use build number as version"
Date: Fri, 02 Jun 2023 16:25:49 +0000
Message-ID: <235621.patch.0a0dce278644@nixpkgs.nixlore.dev>
In-Reply-To: <235621@nixpkgs.nixlore.dev>
References: <235621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235621/commits/0a0dce2786445906948b2d3ece224ca993b419be
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 2f17f70a9ac22048c8a7679fe966fcf58d8881a3.

(cherry picked from commit 203d337779c4035d0272e0b85ca110839036ecc1)
---
 pkgs/applications/editors/jetbrains/update.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/jetbrains/update.py b/pkgs/applications/editors/jetbrains/update.py
index 1c22acf8e747..fe57f75c72e1 100755
--- a/pkgs/applications/editors/jetbrains/update.py
+++ b/pkgs/applications/editors/jetbrains/update.py
@@ -64,7 +64,7 @@ def update_product(name, product):
             build = latest_build(channel)
             new_version = build["@version"]
             new_build_number = build["@fullNumber"]
-            if all(x not in channel["@name"] for x in ["EAP", "Gateway"]):
+            if "EAP" not in channel["@name"]:
                 version_or_build_number = new_version
             else:
                 version_or_build_number = new_build_number
