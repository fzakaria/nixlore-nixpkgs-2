From: "Lucas Hoffmann" <lucc@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] dictdDBs.wordnet: fix integer devision in python3
Date: Mon, 09 Jan 2023 22:52:20 +0000
Message-ID: <209961.patch.01d76ca6c1f2@nixpkgs.nixlore.dev>
In-Reply-To: <209961@nixpkgs.nixlore.dev>
References: <209961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209961/commits/01d76ca6c1f2f71d6078551b84fb00d40df9844b
X-GitHub-Login: barryfm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/dict/wordnet_structures.py | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/dict/wordnet_structures.py b/pkgs/servers/dict/wordnet_structures.py
index bfb07c53dc6e..e5c80b968fc2 100755
--- a/pkgs/servers/dict/wordnet_structures.py
+++ b/pkgs/servers/dict/wordnet_structures.py
@@ -26,6 +26,7 @@
 # written.
 
 import datetime
+import math
 from textwrap import TextWrapper
 
 CAT_ADJECTIVE = 0
@@ -227,7 +228,7 @@ original version.\n\n
       rv = ''
       while (e > 0):
          e -= 1
-         d = (i / 64**e)
+         d = math.floor(i / 64**e)
          rv += cls.base64_map[d]
          i = i % (64**e)
       return rv
