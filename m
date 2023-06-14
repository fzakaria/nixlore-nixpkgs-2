From: "Jairo Llopis" <973709+yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.pkgutil-resolve-name: disable unexisting checks
Date: Wed, 14 Jun 2023 11:00:04 +0000
Message-ID: <237729.patch.acf257276d95@nixpkgs.nixlore.dev>
In-Reply-To: <237729@nixpkgs.nixlore.dev>
References: <237729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237729/commits/acf257276d958a1507513f48bbd0c7c2a9e7b1ae
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 .../python-modules/pkgutil-resolve-name/default.nix            | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/pkgutil-resolve-name/default.nix b/pkgs/development/python-modules/pkgutil-resolve-name/default.nix
index 79c5c209d07b..d70cfd1c4345 100644
--- a/pkgs/development/python-modules/pkgutil-resolve-name/default.nix
+++ b/pkgs/development/python-modules/pkgutil-resolve-name/default.nix
@@ -17,6 +17,9 @@ buildPythonPackage rec {
     hash = "sha256-NX1snmp1VlPP14iTgXwIU682XdUeyX89NYqBk3O70XQ=";
   };
 
+  # has no tests
+  doCheck = false;
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
