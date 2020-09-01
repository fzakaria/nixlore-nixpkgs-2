From: "Scott Worley" <scottworley@scottworley.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtg: Run tests
Date: Tue, 01 Sep 2020 21:47:52 +0000
Message-ID: <96932.patch.8ebee6e3a649@nixpkgs.nixlore.dev>
In-Reply-To: <96932@nixpkgs.nixlore.dev>
References: <96932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96932/commits/8ebee6e3a6495fac27e3ff867014bed8a0e294fb
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/gtg/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/office/gtg/default.nix b/pkgs/applications/office/gtg/default.nix
index d990bc07ad23..9bd25cfff1df 100644
--- a/pkgs/applications/office/gtg/default.nix
+++ b/pkgs/applications/office/gtg/default.nix
@@ -50,9 +50,16 @@ python3Packages.buildPythonApplication rec {
     liblarch
   ];
 
+  checkInputs = with python3Packages; [
+    nose
+    mock
+  ];
+
   format = "other";
   strictDeps = false; # gobject-introspection does not run with strictDeps (https://github.com/NixOS/nixpkgs/issues/56943)
 
+  checkPhase = "python3 ../run-tests";
+
   meta = with stdenv.lib; {
     description = " A personal tasks and TODO-list items organizer.";
     longDescription = ''
