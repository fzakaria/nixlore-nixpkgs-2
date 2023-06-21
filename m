From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] doc/using/overrides: it is possible to use previous arguments in .override
Date: Wed, 21 Jun 2023 14:33:42 +0000
Message-ID: <239005.patch.fb643f326082@nixpkgs.nixlore.dev>
In-Reply-To: <239005@nixpkgs.nixlore.dev>
References: <239005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239005/commits/fb643f3260823fa715cee14c2741dbdbfc522dc0
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/using/overrides.chapter.md | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/doc/using/overrides.chapter.md b/doc/using/overrides.chapter.md
index b251cce4f4d4..060bf051b929 100644
--- a/doc/using/overrides.chapter.md
+++ b/doc/using/overrides.chapter.md
@@ -16,6 +16,12 @@ Example usages:
 pkgs.foo.override { arg1 = val1; arg2 = val2; ... }
 ```
 
+It's also possible to access the previous arguments.
+
+```nix
+pkgs.foo.override (previous: { arg1 = previous.arg1; ... })
+```
+
 <!-- TODO: move below programlisting to a new section about extending and overlays and reference it -->
 
 ```nix
