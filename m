From: "apfelkuchen06" <apfelkuchen@hrnz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] tests/texlive: add a context test
Date: Mon, 20 Mar 2023 06:47:17 +0000
Message-ID: <222142.patch.72e7178d9d45@nixpkgs.nixlore.dev>
In-Reply-To: <222142@nixpkgs.nixlore.dev>
References: <222142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222142/commits/72e7178d9d45f7f7635141d3aaa92091fe715cf2
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since context now uses the luametatex engine, which is not distributed with
texlive, the probability of breaking it when updating increases. Let's add a
simple test just in case.
---
 pkgs/test/texlive/default.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/test/texlive/default.nix b/pkgs/test/texlive/default.nix
index b2b754609e2c..bde1c0bd35bf 100644
--- a/pkgs/test/texlive/default.nix
+++ b/pkgs/test/texlive/default.nix
@@ -30,6 +30,21 @@
     echo success > $out
   '';
 
+  context = runCommand "texlive-test-context" {
+    nativeBuildInputs = [ texlive.combined.scheme-context ];
+    input = builtins.toFile "context-sample.tex" ''
+      \starttext
+      \startsection[title={ConTeXt test document}]
+        This is an {\em incredibly} simple ConTeXt document.
+      \stopsection
+      \stoptext
+    '';
+  }
+  ''
+    export HOME="$(mktemp -d)"
+    context "$input" 2>&1 | tee $out
+  '';
+
   chktex = runCommand "texlive-test-chktex" {
     nativeBuildInputs = [
       (with texlive; combine { inherit scheme-infraonly chktex; })
