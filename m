From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.pydevccu: fix file name
Date: Fri, 31 Dec 2021 20:08:15 +0000
Message-ID: <152989.patch.69f136d18c59@nixpkgs.nixlore.dev>
In-Reply-To: <152989@nixpkgs.nixlore.dev>
References: <152989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152989/commits/69f136d18c59387f68f5159c810d5ad8d8a06423
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydevccu/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pydevccu/default.nix b/pkgs/development/python-modules/pydevccu/default.nix
index fb147b1f8959..ca4c74e2a05c 100644
--- a/pkgs/development/python-modules/pydevccu/default.nix
+++ b/pkgs/development/python-modules/pydevccu/default.nix
@@ -18,6 +18,11 @@ buildPythonPackage rec {
     sha256 = "sha256-/4sJ5T17nCcTjg1Me4zTlOEOkK1py9kl2YeLGv4X6us=";
   };
 
+  postPatch = ''
+    # Fix file name, https://github.com/danielperna84/pydevccu/pull/8
+    mv pydevccu/paramset_descriptions/HmIP-STDH.json pydevccu/paramset_descriptions/HmIP-STHD.json
+  '';
+
   # Module has no tests
   doCheck = false;
 
