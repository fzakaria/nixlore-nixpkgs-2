From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] libreoffice: generate-*-srcs.py Remove export prefix
Date: Tue, 14 Mar 2023 17:37:57 +0000
Message-ID: <221192.patch.8218e8b45716@nixpkgs.nixlore.dev>
In-Reply-To: <221192@nixpkgs.nixlore.dev>
References: <221192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221192/commits/8218e8b45716c86790ea4aabf3545e4bef7a82b2
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed for both fresh and still variants upcoming updates, in order to
parse the download.lst file correctly.
---
 .../office/libreoffice/generate-libreoffice-srcs.py             | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/office/libreoffice/generate-libreoffice-srcs.py b/pkgs/applications/office/libreoffice/generate-libreoffice-srcs.py
index c4d15927f380..3126d0b48251 100755
--- a/pkgs/applications/office/libreoffice/generate-libreoffice-srcs.py
+++ b/pkgs/applications/office/libreoffice/generate-libreoffice-srcs.py
@@ -201,7 +201,7 @@ def parse_line(line):
     if re.match('\s*(#.*)?$', line):
         return 'nothing'
 
-    match = re.match('\s*export\s+([^:\s]+)\s*:=\s*(.*)$', line)
+    match = re.match('([^:\s]+)\s*:=\s*(.*)$', line)
 
     if match:
         return {
