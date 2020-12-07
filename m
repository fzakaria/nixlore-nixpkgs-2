From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ueberzug: Disable tests cause none are included
Date: Mon, 07 Dec 2020 07:49:06 +0000
Message-ID: <106146.patch.0f81933a7de7@nixpkgs.nixlore.dev>
In-Reply-To: <106146@nixpkgs.nixlore.dev>
References: <106146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106146/commits/0f81933a7de7b3824654511064388c61034b1aa3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ueberzug/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/ueberzug/default.nix b/pkgs/development/python-modules/ueberzug/default.nix
index ca0d973e8d68..d433b1a6b479 100644
--- a/pkgs/development/python-modules/ueberzug/default.nix
+++ b/pkgs/development/python-modules/ueberzug/default.nix
@@ -14,8 +14,13 @@ buildPythonPackage rec {
   };
 
   buildInputs = [ libX11 libXext ];
+
   propagatedBuildInputs = [ attrs docopt pillow psutil xlib ];
 
+  doCheck = false;
+
+  pythonImportsCheck = [ "ueberzug" ];
+
   meta = with lib; {
     homepage = "https://github.com/seebye/ueberzug";
     description = "An alternative for w3mimgdisplay";
