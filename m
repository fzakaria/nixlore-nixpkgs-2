From: =?utf-8?q?Alejandro_S=C3=A1nchez_Medina?= <alejandrosanchzmedina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] Apply suggestions from code review
Date: Thu, 28 Sep 2023 16:59:20 +0000
Message-ID: <257861.patch.e014efc6b97c@nixpkgs.nixlore.dev>
In-Reply-To: <257861@nixpkgs.nixlore.dev>
References: <257861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257861/commits/e014efc6b97ce7bcec59f0aaf34c84d5c3ff156f
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Valentin Gagarin <valentin.gagarin@tweag.io>
---
 doc/stdenv/stdenv.chapter.md | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
index 30f719a599cc..1ea7c19518ab 100644
--- a/doc/stdenv/stdenv.chapter.md
+++ b/doc/stdenv/stdenv.chapter.md
@@ -991,8 +991,11 @@ Hook executed at the end of the fixup phase.
 
 If set to `true`, the standard environment will enable debug information in C/C++ builds. After installation, the debug information will be separated from the executables and stored in the output named `debug`. (This output is enabled automatically; you don’t need to set the `outputs` attribute explicitly.) To be precise, the debug information is stored in `debug/lib/debug/.build-id/XX/YYYY…`, where \<XXYYYY…\> is the \<build ID\> of the binary — a SHA-1 hash of the contents of the binary. Debuggers like GDB use the build ID to look up the separated debug information.
 
-For example, to make GDB able to find debug information for the `socat` package and its dependencies, you can use the following
-`shell.nix`:
+:::{.example #ex-gdb-debug-symbols-socat}
+
+# Enable debug symbols for use with GDB
+
+To make GDB find debug information for the `socat` package and its dependencies, you can use the following shell.nix`:
 
 ```.nix
 let
