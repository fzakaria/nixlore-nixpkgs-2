From: "lxb" <liuxiaobo666233@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Delete patches in imbox.
Date: Mon, 25 Apr 2022 07:07:15 +0000
Message-ID: <170213.patch.03660ca91cd8@nixpkgs.nixlore.dev>
In-Reply-To: <170213@nixpkgs.nixlore.dev>
References: <170213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170213/commits/03660ca91cd8bbc6674145c1056a92ab744ef82f
X-GitHub-Login: liuhh666233
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/imbox/default.nix          |  5 --
 .../Support-to-connect-163-mail-server.patch  | 58 -------------------
 ...o-parse-chinese-attachment-file-name.patch | 58 -------------------
 3 files changed, 121 deletions(-)
 delete mode 100644 pkgs/development/python-modules/imbox/patches/Support-to-connect-163-mail-server.patch
 delete mode 100644 pkgs/development/python-modules/imbox/patches/Support-to-parse-chinese-attachment-file-name.patch

diff --git a/pkgs/development/python-modules/imbox/default.nix b/pkgs/development/python-modules/imbox/default.nix
index f49599e2769b..71c37e6e700b 100644
--- a/pkgs/development/python-modules/imbox/default.nix
+++ b/pkgs/development/python-modules/imbox/default.nix
@@ -12,11 +12,6 @@ buildPythonPackage rec {
     sha256 = "sha256-4qMchhpkZK3cmrtRSd18PLaz/vaIE+jBIjfJnI11SWk=";
   };
 
-  patches = [
-    ./patches/Support-to-connect-163-mail-server.patch
-    ./patches/Support-to-parse-chinese-attachment-file-name.patch
-  ];
-
   propagatedBuildInputs = [ chardet ];
 
   doCheck = false;
diff --git a/pkgs/development/python-modules/imbox/patches/Support-to-connect-163-mail-server.patch b/pkgs/development/python-modules/imbox/patches/Support-to-connect-163-mail-server.patch
deleted file mode 100644
index dd13cb983bb8..000000000000
--- a/pkgs/development/python-modules/imbox/patches/Support-to-connect-163-mail-server.patch
+++ /dev/null
@@ -1,58 +0,0 @@
-From d69216bc20d7da98f6c5d370f77cb119aa107a08 Mon Sep 17 00:00:00 2001
-From: lxb <liuxiaobo666233@gmail.com>
-Date: Mon, 25 Apr 2022 14:49:01 +0800
-Subject: [PATCH 1/2] Support to connect 163 mail server.
-
----
- imbox/imap.py | 21 +++++++++++++++++++--
- 1 file changed, 19 insertions(+), 2 deletions(-)
-
-diff --git a/imbox/imap.py b/imbox/imap.py
-index 6474eab..7e8de8d 100644
---- a/imbox/imap.py
-+++ b/imbox/imap.py
-@@ -1,4 +1,4 @@
--from imaplib import IMAP4, IMAP4_SSL
-+from imaplib import IMAP4, IMAP4_SSL, Commands
- 
- import logging
- import ssl as pythonssllib
-@@ -8,8 +8,9 @@ logger = logging.getLogger(__name__)
- 
- class ImapTransport:
- 
--    def __init__(self, hostname, port=None, ssl=True, ssl_context=None, starttls=False):
-+    def __init__(self, hostname, port=None, ssl=True, ssl_context=None, starttls=False,vendor="gmail"):
-         self.hostname = hostname
-+        self.vendor = vendor
- 
-         if ssl:
-             self.port = port or 993
-@@ -31,7 +32,23 @@ class ImapTransport:
- 
-     def connect(self, username, password):
-         self.server.login(username, password)
-+        if self.vendor == "163":
-+            self._add_auth()
-         self.server.select()
-         logger.debug("Logged into server {} and selected mailbox 'INBOX'"
-                      .format(self.hostname))
-         return self.server
-+    
-+    def _add_auth(self):
-+        Commands["ID"] = "AUTH"
-+        args = (
-+            "name",
-+            "XXXX",
-+            "contact",
-+            "XXXX@163.com",
-+            "version",
-+            "1.0.0",
-+            "vendor",
-+            "myclient",
-+        )
-+        self.server._simple_command("ID", '("' + '" "'.join(args) + '")')
-\ No newline at end of file
--- 
-2.31.1
-
diff --git a/pkgs/development/python-modules/imbox/patches/Support-to-parse-chinese-attachment-file-name.patch b/pkgs/development/python-modules/imbox/patches/Support-to-parse-chinese-attachment-file-name.patch
deleted file mode 100644
index c6c03022d2da..000000000000
--- a/pkgs/development/python-modules/imbox/patches/Support-to-parse-chinese-attachment-file-name.patch
+++ /dev/null
@@ -1,58 +0,0 @@
-From 5d575fa219be152941d4c72dc8e5115200de169f Mon Sep 17 00:00:00 2001
-From: lxb <liuxiaobo666233@gmail.com>
-Date: Mon, 25 Apr 2022 14:50:12 +0800
-Subject: [PATCH 2/2] Support to parse chinese attachment file name.
-
----
- imbox/parser.py | 28 ++++++++++------------------
- 1 file changed, 10 insertions(+), 18 deletions(-)
-
-diff --git a/imbox/parser.py b/imbox/parser.py
-index 7405cae..45bd658 100644
---- a/imbox/parser.py
-+++ b/imbox/parser.py
-@@ -124,6 +124,7 @@ def parse_attachment(message_part):
-         ]
- 
-         if dispositions[0].lower() in ["attachment", "inline"]:
-+            attachment_file_name = message_part.get_filename()
-             file_data = message_part.get_payload(decode=True)
- 
-             attachment = {
-@@ -132,24 +133,15 @@ def parse_attachment(message_part):
-                 'content': io.BytesIO(file_data),
-                 'content-id': message_part.get("Content-ID", None)
-             }
--            filename_parts = []
--            for param in dispositions[1:]:
--                if param:
--                    name, value = decode_param(param)
--
--                    # Check for split filename
--                    s_name = name.rstrip('*').split("*")
--                    if s_name[0] == 'filename':
--                        # If this is a split file name - use the number after the * as an index to insert this part
--                        if len(s_name) > 1 and s_name[1] != '':
--                            filename_parts.insert(int(s_name[1]),value[1:-1] if value.startswith('"') else value)
--                        else:
--                            filename_parts.insert(0,value[1:-1] if value.startswith('"') else value)
--
--                    if 'create-date' in name:
--                        attachment['create-date'] = value
--
--            attachment['filename'] = "".join(filename_parts)
-+            
-+            (decoded_string,charset),*_ = email.header.decode_header(attachment_file_name)
-+
-+            if charset:
-+                file_name = decoded_string.decode(charset)
-+            else:
-+                file_name = decoded_string
-+
-+            attachment['filename'] = file_name
-             return attachment
- 
-     return None
--- 
-2.31.1
-
