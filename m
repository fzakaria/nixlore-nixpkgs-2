From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jrnl: 3.3 -> 4.0.1
Date: Mon, 04 Sep 2023 20:13:12 +0000
Message-ID: <253311.patch.1bd2aad71823@nixpkgs.nixlore.dev>
In-Reply-To: <253311@nixpkgs.nixlore.dev>
References: <253311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253311/commits/1bd2aad718238eb3ec78eed517314f1c14fc0c79
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog 4.0: https://github.com/jrnl-org/jrnl/releases/tag/v4.0
Changelog 4.0.1: https://github.com/jrnl-org/jrnl/releases/tag/v4.0.1

Both bdd and rich have been updated upstream, so the workarounds are no
longer required
---
 pkgs/applications/misc/jrnl/default.nix | 17 ++++-------------
 1 file changed, 4 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/misc/jrnl/default.nix b/pkgs/applications/misc/jrnl/default.nix
index 985ce9c1d1658..8dacbf8145139 100644
--- a/pkgs/applications/misc/jrnl/default.nix
+++ b/pkgs/applications/misc/jrnl/default.nix
@@ -5,14 +5,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "jrnl";
-  version = "3.3";
+  version = "4.0.1";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "jrnl-org";
     repo = pname;
     rev = "refs/tags/v${version}";
-    sha256 = "sha256-e2w0E8t6s0OWx2ROme2GdyzWhmCc6hnMfSdLTZqt3bg=";
+    hash = "sha256-NpI19NQxfDiqcfFI9kMqfMboI4fQTqCG7AoG9o8YoEI=";
   };
 
   nativeBuildInputs = with python3.pkgs; [
@@ -42,17 +42,6 @@ python3.pkgs.buildPythonApplication rec {
     toml
   ];
 
-  # Upstream expects a old pytest-bdd version
-  # Once it changes we should update here too
-  # https://github.com/jrnl-org/jrnl/blob/develop/poetry.lock#L732
-  disabledTests = [
-    "bdd"
-  ];
-
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace 'rich = "^12.2.0"' 'rich = ">=12.2.0, <14.0.0"'
-  '';
 
   preCheck = ''
     export HOME=$(mktemp -d);
@@ -63,9 +52,11 @@ python3.pkgs.buildPythonApplication rec {
   ];
 
   meta = with lib; {
+    changelog = "https://github.com/jrnl-org/jrnl/releases/tag/v${version}";
     description = "Simple command line journal application that stores your journal in a plain text file";
     homepage = "https://jrnl.sh/";
     license = licenses.gpl3Only;
     maintainers = with maintainers; [ bryanasdev000 zalakain ];
+    mainProgram = "jrnl";
   };
 }
