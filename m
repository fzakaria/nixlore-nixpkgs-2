From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/37] pythonPackages.pygobject3: cairo is not a Python dep
Date: Tue, 03 Nov 2020 11:05:33 +0000
Message-ID: <102613.patch.f9463e3b3279@nixpkgs.nixlore.dev>
In-Reply-To: <102613@nixpkgs.nixlore.dev>
References: <102613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102613/commits/f9463e3b327986766d50fbd98fe6e6df4255b5bd
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pygobject/3.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pygobject/3.nix b/pkgs/development/python-modules/pygobject/3.nix
index 03ce6df41882..4593b1d7465b 100644
--- a/pkgs/development/python-modules/pygobject/3.nix
+++ b/pkgs/development/python-modules/pygobject/3.nix
@@ -19,7 +19,8 @@ buildPythonPackage rec {
   nativeBuildInputs = [ pkgconfig meson ninja gobject-introspection ];
   buildInputs = [ glib gobject-introspection ]
                  ++ stdenv.lib.optionals stdenv.isDarwin [ which ncurses ];
-  requiredPythonModules = [ pycairo cairo ];
+  propagatedBuildInputs = [ cairo ];
+  requiredPythonModules = [ pycairo  ];
 
   passthru = {
     updateScript = gnome3.updateScript {
