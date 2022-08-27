From: "amesgen" <amesgen@amesgen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/lib/make-options-doc: tweak CommonMark name escaping
Date: Sat, 27 Aug 2022 20:56:53 +0000
Message-ID: <188538.patch.875e11754364@nixpkgs.nixlore.dev>
In-Reply-To: <188538@nixpkgs.nixlore.dev>
References: <188538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188538/commits/875e117543640fe3c39ba7f1522c6f153684557b
X-GitHub-Login: amesgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current escaping mechanism of option names does not work with some common
markdown libraries like python-markdown: `a.\<b\>.c` is converted to HTML which
is displayed as `a.\<b>.c` (cf. [babelmark3][1]) instead of the intended
`a.<b>.c`. This PR makes the escaping more universal.

Alternatively, this could be fixed by replacing `<`/`>`/ by `&lt;`/`&gt;`, but
using proper HTML escaping felt a bit more principled.

[1]: https://babelmark.github.io
---
 nixos/lib/make-options-doc/generateCommonMark.py | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/lib/make-options-doc/generateCommonMark.py b/nixos/lib/make-options-doc/generateCommonMark.py
index 404e53b0df9c..a09192a6e6af 100644
--- a/nixos/lib/make-options-doc/generateCommonMark.py
+++ b/nixos/lib/make-options-doc/generateCommonMark.py
@@ -1,9 +1,10 @@
 import json
 import sys
+import html
 
 options = json.load(sys.stdin)
 for (name, value) in options.items():
-    print('##', name.replace('<', '\\<').replace('>', '\\>'))
+    print('##', html.escape(name))
     print(value['description'])
     print()
     if 'type' in value:
