From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.adblock: Substitute bogus version
Date: Fri, 17 Mar 2023 20:20:37 +0000
Message-ID: <221719.patch.741d9c276626@nixpkgs.nixlore.dev>
In-Reply-To: <221719@nixpkgs.nixlore.dev>
References: <221719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221719/commits/741d9c276626842dfed92fa7aa605f3ff2a9ccc1
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream sets 0.0.0 as the version in pyprojecy.toml with no
indication, how the version gets set dynamically.
---
 pkgs/development/python-modules/adblock/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/adblock/default.nix b/pkgs/development/python-modules/adblock/default.nix
index 7dfe54fddbc4..e4a0ede52d68 100644
--- a/pkgs/development/python-modules/adblock/default.nix
+++ b/pkgs/development/python-modules/adblock/default.nix
@@ -39,6 +39,11 @@ buildPythonPackage rec {
     })
   ];
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace "0.0.0" "${version}"
+  '';
+
   cargoDeps = rustPlatform.fetchCargoTarball {
     inherit src;
     name = "${pname}-${version}";
