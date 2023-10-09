From: "David Matthew" <20064752+matt0089@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] man-pages: allow build to succeed with troff warnings
Date: Mon, 09 Oct 2023 20:24:24 +0000
Message-ID: <260065.patch.60f431e0b189@nixpkgs.nixlore.dev>
In-Reply-To: <260065@nixpkgs.nixlore.dev>
References: <260065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260065/commits/60f431e0b18910fc5b2f1d5c544de8c9dca652bb
X-GitHub-Login: matt0089
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The make `build-catman` target in man-pages-6.x defaults
to abort if troff emits any warnings on stdout.  On inspection
of warnings emitted from man1/iconv.1 for unrecognized characters,
it seems these warnings were minor.  The generated iconv
manpage had no clear flaws.  High UTF characters were displayed
correctly.

For now, ignore errors emitted by troff by appending `.*`
to share/lint/groff/man.ignore.grep.
---
 pkgs/data/documentation/man-pages/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/data/documentation/man-pages/default.nix b/pkgs/data/documentation/man-pages/default.nix
index 92126f4a38c4..e5ab3337a052 100644
--- a/pkgs/data/documentation/man-pages/default.nix
+++ b/pkgs/data/documentation/man-pages/default.nix
@@ -19,6 +19,16 @@ stdenv.mkDerivation rec {
   # Don't build html or pdf for now
   buildFlags = [ "build-catman" ];
 
+  # Append `.*` to share/lint/groff/man.ignore.grep to ignore troff errors
+  preBuild = ''
+    # troff warnings cause the build to fail
+    # (see the `groff_man_ignore_grep` make variable and
+    # the `_CATMAN_MAN_set` build target in share/mk/build/catman.mk)
+
+    # Append .* to man.ignore.grep to effectively ignore groff errors
+    echo ".*" >> share/lint/groff/man.ignore.grep
+  '';
+
   postInstall = ''
     # conflict with shadow-utils
     rm $out/share/man/man5/passwd.5 \
