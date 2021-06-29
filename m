From: "Ivan Tkachev" <ivan.tkachev@annalect.omd.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python3Packages.cattrs: disable for python older than 3.7
Date: Tue, 29 Jun 2021 14:22:35 +0000
Message-ID: <128632.patch.2fee354ae4be@nixpkgs.nixlore.dev>
In-Reply-To: <128632@nixpkgs.nixlore.dev>
References: <128632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128632/commits/2fee354ae4be76a71bd0f4dc8b0a68cd6f55f9c0
X-GitHub-Login: ivan-tkatchev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cattrs/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/cattrs/default.nix b/pkgs/development/python-modules/cattrs/default.nix
index 7f51c89e3e4e..409fc7b28de5 100644
--- a/pkgs/development/python-modules/cattrs/default.nix
+++ b/pkgs/development/python-modules/cattrs/default.nix
@@ -1,6 +1,7 @@
 { lib
 , attrs
 , bson
+, pythonOlder
 , buildPythonPackage
 , fetchFromGitHub
 , hypothesis
@@ -18,6 +19,10 @@ buildPythonPackage rec {
   version = "1.7.0";
   format = "pyproject";
 
+  # https://cattrs.readthedocs.io/en/latest/history.html#id33:
+  # "Python 2, 3.5 and 3.6 support removal. If you need it, use a version below 1.1.0."
+  disabled = pythonOlder "3.7";
+
   src = fetchFromGitHub {
     owner = "Tinche";
     repo = pname;
