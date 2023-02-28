From: "Mika Tammi" <mika.tammi@unikie.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gbinder-python: fix cross-compilation
Date: Tue, 28 Feb 2023 20:52:26 +0000
Message-ID: <218881.patch.be31f4a47e90@nixpkgs.nixlore.dev>
In-Reply-To: <218881@nixpkgs.nixlore.dev>
References: <218881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218881/commits/be31f4a47e90ffe395d20f4e060a5c0651f13246
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Mika Tammi <mika.tammi@unikie.com>
---
 pkgs/development/python-modules/gbinder-python/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/gbinder-python/default.nix b/pkgs/development/python-modules/gbinder-python/default.nix
index e575c51e315f..9d9b906e2443 100644
--- a/pkgs/development/python-modules/gbinder-python/default.nix
+++ b/pkgs/development/python-modules/gbinder-python/default.nix
@@ -26,6 +26,11 @@ buildPythonPackage rec {
     pkg-config
   ];
 
+  postPatch = ''
+    # Fix pkg-config name for cross-compilation
+    substituteInPlace setup.py --replace "pkg-config" "$PKG_CONFIG"
+  '';
+
   setupPyGlobalFlags = [ "--cython" ];
 
   meta = with lib; {
