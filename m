From: "Alex Wied" <centromere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.azure-core: Fix sandboxed build on Darwin
Date: Thu, 25 Aug 2022 02:15:43 +0000
Message-ID: <188241.patch.d87d9845153b@nixpkgs.nixlore.dev>
In-Reply-To: <188241@nixpkgs.nixlore.dev>
References: <188241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188241/commits/d87d9845153bbcf11686ef9e719fcaaa3167f950
X-GitHub-Login: centromere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/azure-core/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/azure-core/default.nix b/pkgs/development/python-modules/azure-core/default.nix
index 5237130f59f8..ae0f259e113e 100644
--- a/pkgs/development/python-modules/azure-core/default.nix
+++ b/pkgs/development/python-modules/azure-core/default.nix
@@ -21,6 +21,8 @@ buildPythonPackage rec {
   pname = "azure-core";
   disabled = pythonOlder "3.6";
 
+  __darwinAllowLocalNetworking = true;
+
   src = fetchPypi {
     inherit pname version;
     extension = "zip";
