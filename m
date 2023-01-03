From: "Tom Torsney-Weir" <torsneyt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] added packaging and tpying-extensions deps
Date: Tue, 03 Jan 2023 10:57:19 +0000
Message-ID: <208862.patch.e02fda92052f@nixpkgs.nixlore.dev>
In-Reply-To: <208862@nixpkgs.nixlore.dev>
References: <208862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208862/commits/e02fda92052f84ece73652628ce73f4cd436f395
X-GitHub-Login: gabysbrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are required dependencies for the jira package. Without these importing the jira package will cause a ModuleNotFoundError
---
 pkgs/development/python-modules/jira/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/jira/default.nix b/pkgs/development/python-modules/jira/default.nix
index 264bef920ea2..a12e9f8ade19 100644
--- a/pkgs/development/python-modules/jira/default.nix
+++ b/pkgs/development/python-modules/jira/default.nix
@@ -39,6 +39,8 @@ buildPythonPackage rec {
     keyring
     requests-oauthlib
     requests-toolbelt
+    packaging
+    typing-extensions
   ];
 
   checkInputs = [
