From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] nixos/make-options-doc: Support newline md node
Date: Mon, 27 Jun 2022 15:45:47 +0000
Message-ID: <179351.patch.f900ed1749f1@nixpkgs.nixlore.dev>
In-Reply-To: <179351@nixpkgs.nixlore.dev>
References: <179351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179351/commits/f900ed1749f1fd94f86fd0997b85a110be4e6648
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This occurs in the ast generated for blockquotes.
---
 nixos/lib/make-options-doc/mergeJSON.py | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/lib/make-options-doc/mergeJSON.py b/nixos/lib/make-options-doc/mergeJSON.py
index 7010a8873d5b..0e64efad7efa 100644
--- a/nixos/lib/make-options-doc/mergeJSON.py
+++ b/nixos/lib/make-options-doc/mergeJSON.py
@@ -65,6 +65,8 @@ def convertMD(options: Dict[str, Any]) -> str:
             return escape(text)
         def paragraph(self, text):
             return text + "\n\n"
+        def newline(self):
+            return "<literallayout>\n</literallayout>"
         def codespan(self, text):
             return f"<literal>{text}</literal>"
         def block_code(self, text, info=None):
