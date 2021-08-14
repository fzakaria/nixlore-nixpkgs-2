From: "Yorick van Pelt" <yorick@yorickvanpelt.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] asterisk: fix missing newline in json
Date: Sat, 14 Aug 2021 13:02:10 +0000
Message-ID: <134011.patch.a8a96f20e624@nixpkgs.nixlore.dev>
In-Reply-To: <134011@nixpkgs.nixlore.dev>
References: <134011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134011/commits/a8a96f20e624d82d5ec75b4f143b05cbb30a5d1a
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 823ac1645025b68cf9a2fcab02c597619efc06bb)
---
 pkgs/servers/asterisk/update.py     | 2 +-
 pkgs/servers/asterisk/versions.json | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/asterisk/update.py b/pkgs/servers/asterisk/update.py
index d194481c6f4f..5a7fabf9d676 100755
--- a/pkgs/servers/asterisk/update.py
+++ b/pkgs/servers/asterisk/update.py
@@ -33,4 +33,4 @@ except:
     pass
 
 with open("versions.json", "w") as out_file:
-    out_file.write(json.dumps(out, sort_keys=True, indent=2))
+    out_file.write(json.dumps(out, sort_keys=True, indent=2) + "\n")
diff --git a/pkgs/servers/asterisk/versions.json b/pkgs/servers/asterisk/versions.json
index 4f963674c0d2..93d2539993de 100644
--- a/pkgs/servers/asterisk/versions.json
+++ b/pkgs/servers/asterisk/versions.json
@@ -15,4 +15,4 @@
     "sha256": "e7d78716a0deeadf24b7d537cd24c11c2d9a096265eefc9470565c4da0fc54c7",
     "version": "18.5.1"
   }
-}
\ No newline at end of file
+}
