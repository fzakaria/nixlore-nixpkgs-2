From: "Alex Wied" <centromere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.responses: Fix sandboxed build on Darwin
Date: Thu, 25 Aug 2022 01:05:11 +0000
Message-ID: <188237.patch.392811708825@nixpkgs.nixlore.dev>
In-Reply-To: <188237@nixpkgs.nixlore.dev>
References: <188237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188237/commits/392811708825f15e0c43b46e677e950a9deaec79
X-GitHub-Login: centromere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/responses/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/responses/default.nix b/pkgs/development/python-modules/responses/default.nix
index 1343aa6cfd01..21e3dd38cdb8 100644
--- a/pkgs/development/python-modules/responses/default.nix
+++ b/pkgs/development/python-modules/responses/default.nix
@@ -15,6 +15,8 @@ buildPythonPackage rec {
 
   disabled = pythonOlder "3.7";
 
+  __darwinAllowLocalNetworking = true;
+
   src = fetchFromGitHub {
     owner = "getsentry";
     repo = pname;
