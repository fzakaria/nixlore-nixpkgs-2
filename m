From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] doc/using/overrides: it is possible to use previous arguments in .override
Date: Sat, 01 Jul 2023 13:34:37 +0000
Message-ID: <240910.patch.9bf9306c456f@nixpkgs.nixlore.dev>
In-Reply-To: <240910@nixpkgs.nixlore.dev>
References: <240910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240910/commits/9bf9306c456f557b6ef51288ab97ec68c0df5e72
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fb643f3260823fa715cee14c2741dbdbfc522dc0)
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
