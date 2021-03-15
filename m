From: "Flakebi" <flakebi@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] scripts.pluginupdate: write final newline
Date: Mon, 15 Mar 2021 23:02:30 +0000
Message-ID: <116485.patch.04184cd64f5c@nixpkgs.nixlore.dev>
In-Reply-To: <116485@nixpkgs.nixlore.dev>
References: <116485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116485/commits/04184cd64f5c38cb5a9f882d2026f8663e6742c8
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

json.dump does not write any newline, so the final newline in the file
is missing.
---
 maintainers/scripts/pluginupdate.py | 1 +
 1 file changed, 1 insertion(+)

diff --git a/maintainers/scripts/pluginupdate.py b/maintainers/scripts/pluginupdate.py
index 9ac1ccffb789..00a205313be8 100644
--- a/maintainers/scripts/pluginupdate.py
+++ b/maintainers/scripts/pluginupdate.py
@@ -416,6 +416,7 @@ def rewrite_input(
                 }
         with open(deprecated, "w") as f:
             json.dump(deprecations, f, indent=4, sort_keys=True)
+            f.write("\n")
 
     lines = sorted(lines, key=str.casefold)
 
