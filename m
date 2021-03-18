From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/development/python-modules/mplfinance/default.nix
Date: Thu, 18 Mar 2021 09:57:25 +0000
Message-ID: <116728.patch.73d48a13bde0@nixpkgs.nixlore.dev>
In-Reply-To: <116728@nixpkgs.nixlore.dev>
References: <116728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116728/commits/73d48a13bde0014ddbf47f4f0182e14b99fabd2f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mplfinance/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/mplfinance/default.nix b/pkgs/development/python-modules/mplfinance/default.nix
index 7d3e59208b64..b1d0bf2b9aa9 100644
--- a/pkgs/development/python-modules/mplfinance/default.nix
+++ b/pkgs/development/python-modules/mplfinance/default.nix
@@ -11,6 +11,12 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ matplotlib pandas ];
 
+  # tests are only included on GitHub where this version misses a tag
+  # and half of them fail
+  doCheck = false;
+
+  pythonImportsCheck = [ "mplfinance" ];
+
   meta = with lib; {
     description = "Matplotlib utilities for the visualization, and visual analysis, of financial data";
     homepage = "https://github.com/matplotlib/mplfinance";
