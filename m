From: "Alex Wied" <centromere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-socks: Fix sandboxed build on Darwin
Date: Thu, 25 Aug 2022 02:52:03 +0000
Message-ID: <188246.patch.6c0348fe8760@nixpkgs.nixlore.dev>
In-Reply-To: <188246@nixpkgs.nixlore.dev>
References: <188246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188246/commits/6c0348fe8760352e8fe9e2ea7182cf70b200e156
X-GitHub-Login: centromere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-socks/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/python-socks/default.nix b/pkgs/development/python-modules/python-socks/default.nix
index 5254a6cbab25..b0d0fbd36616 100644
--- a/pkgs/development/python-modules/python-socks/default.nix
+++ b/pkgs/development/python-modules/python-socks/default.nix
@@ -19,6 +19,8 @@ buildPythonPackage rec {
 
   disabled = pythonOlder "3.6.1";
 
+  __darwinAllowLocalNetworking = true;
+
   src = fetchFromGitHub {
     owner = "romis2012";
     repo = pname;
