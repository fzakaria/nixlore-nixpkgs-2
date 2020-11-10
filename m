From: "nixpkgs-review" <nixpkgs-review@example.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maestral-qt: 1.2.1 -> 1.2.2
Date: Tue, 10 Nov 2020 17:35:25 +0000
Message-ID: <103327.patch.f01c236e9bc1@nixpkgs.nixlore.dev>
In-Reply-To: <103327@nixpkgs.nixlore.dev>
References: <103327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103327/commits/f01c236e9bc1dd0126780c449405dda0d02c68f8
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/maestral-qt/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/maestral-qt/default.nix b/pkgs/applications/networking/maestral-qt/default.nix
index d4cfd38c50dc..ee6f91fe6b2c 100644
--- a/pkgs/applications/networking/maestral-qt/default.nix
+++ b/pkgs/applications/networking/maestral-qt/default.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "maestral-qt";
-  version = "1.2.1";
+  version = "1.2.2";
   disabled = python3.pkgs.pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "SamSchott";
     repo = "maestral-qt";
     rev = "v${version}";
-    sha256 = "sha256-7qpVyQUbT+GChJl1TnKOONSyRDvzQ0M2z9RdN7PNl9U=";
+    sha256 = "sha256-Ax1D4QupSIYNsvhWu4IiT5L5N5A4TLVNz3B6CQOpZGk=";
   };
 
   propagatedBuildInputs = with python3.pkgs; [
@@ -24,6 +24,8 @@ python3.pkgs.buildPythonApplication rec {
     maestral
     packaging
     pyqt5
+  ] ++ lib.optionals (pythonOlder "3.9") [
+    python3.pkgs.importlib-resources
   ];
 
   nativeBuildInputs = [ wrapQtAppsHook ];
