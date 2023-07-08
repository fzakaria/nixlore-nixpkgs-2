From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/contributing: Fix build instructions
Date: Sat, 08 Jul 2023 19:05:25 +0000
Message-ID: <242326.patch.e3b1dff2124c@nixpkgs.nixlore.dev>
In-Reply-To: <242326@nixpkgs.nixlore.dev>
References: <242326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242326/commits/e3b1dff2124c68b6845b9201f148fd0cf3502e4a
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's quicker than make ever was, I'm pretty sure,
and that makes quickness irrelevant. The best kind of quick!
---
 .../contributing-to-documentation.chapter.md  | 19 +++----------------
 1 file changed, 3 insertions(+), 16 deletions(-)

diff --git a/doc/contributing/contributing-to-documentation.chapter.md b/doc/contributing/contributing-to-documentation.chapter.md
index a732eee4b962..476eb9d51afb 100644
--- a/doc/contributing/contributing-to-documentation.chapter.md
+++ b/doc/contributing/contributing-to-documentation.chapter.md
@@ -2,26 +2,13 @@
 
 The sources of the Nixpkgs manual are in the [doc](https://github.com/NixOS/nixpkgs/tree/master/doc) subdirectory of the Nixpkgs repository. The manual is still partially written in DocBook but it is progressively being converted to [Markdown](#sec-contributing-markup).
 
-You can quickly check your edits with `make`:
+You can check your edits with `nix-build`:
 
 ```ShellSession
-$ cd /path/to/nixpkgs/doc
-$ nix-shell
-[nix-shell]$ make
+[nixpkgs]$ nix-build ./doc
 ```
 
-If you experience problems, run `make debug` to help understand the docbook errors.
-
-After making modifications to the manual, it's important to build it before committing. You can do that as follows:
-
-```ShellSession
-$ cd /path/to/nixpkgs/doc
-$ nix-shell
-[nix-shell]$ make clean
-[nix-shell]$ nix-build .
-```
-
-If the build succeeds, the manual will be in `./result/share/doc/nixpkgs/manual.html`.
+This makes the built manual available in `result/share/doc/nixpkgs/manual.html`.
 
 ## Syntax {#sec-contributing-markup}
 
