From: "David Arnold" <dar@xoe.solutions>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/23] fixup! nixos/test-driver: refactor logging adapter
Date: Wed, 02 Jun 2021 19:54:44 +0000
Message-ID: <125418.patch.545d19947f04@nixpkgs.nixlore.dev>
In-Reply-To: <125418@nixpkgs.nixlore.dev>
References: <125418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125418/commits/545d19947f0492e05d281013b346e72ee709e5d0
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/lib/logger.py | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/nixos/lib/test-driver/lib/logger.py b/nixos/lib/test-driver/lib/logger.py
index 9ad2fcb46cc0..77a2f29ac818 100644
--- a/nixos/lib/test-driver/lib/logger.py
+++ b/nixos/lib/test-driver/lib/logger.py
@@ -33,6 +33,10 @@ class Logger:
         yield
 
 
+def sanitise(message: str) -> str:
+    return "".join(ch for ch in message if unicodedata.category(ch)[0] != "C")
+
+
 class XmlLogger(Logger):
     def __init__(self) -> None:
         Logger.__init__(self)
@@ -53,9 +57,6 @@ class XmlLogger(Logger):
         self.xml.endDocument()
         self.logfile_handle.close()
 
-    def _sanitise(self, message: str) -> str:
-        return "".join(ch for ch in message if unicodedata.category(ch)[0] != "C")
-
     def _log_line(self, message: str, attributes: Dict[str, str]) -> None:
         self.xml.startElement("line", attributes)
         self.xml.characters(message)
@@ -79,7 +80,7 @@ class XmlLogger(Logger):
             while True:
                 item = self.queue.get_nowait()
                 (msg, attributes) = item
-                self.log_line(self._sanitise(msg), attributes)
+                self._log_line(sanitise(msg), attributes)
         except Empty:
             pass
 
@@ -93,10 +94,10 @@ class XmlLogger(Logger):
         self.xml.endElement("head")
 
         tic = time.time()
-        self.drain_log_queue()
+        self._drain_log_queue()
         yield
-        self.drain_log_queue()
+        self._drain_log_queue()
         toc = time.time()
-        self.log("({:.2f} seconds)".format(toc - tic))
+        self.log_machinestate(f"({(toc-tic):.2f} seconds)")
 
         self.xml.endElement("nest")
