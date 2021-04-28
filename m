From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gupnp-igd: disable tests
Date: Wed, 28 Apr 2021 16:35:12 +0000
Message-ID: <121051.patch.de5f4c6bae88@nixpkgs.nixlore.dev>
In-Reply-To: <121051@nixpkgs.nixlore.dev>
References: <121051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121051/commits/de5f4c6bae884676ab950e62510d57a472ce6dc8
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only runs one test, and that test seems to get stuck sometimes.

Fixes: https://github.com/NixOS/nixpkgs/issues/119288
---
 pkgs/development/libraries/gupnp-igd/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gupnp-igd/default.nix b/pkgs/development/libraries/gupnp-igd/default.nix
index 09fae015b503..233eb7e3c85f 100644
--- a/pkgs/development/libraries/gupnp-igd/default.nix
+++ b/pkgs/development/libraries/gupnp-igd/default.nix
@@ -44,7 +44,9 @@ stdenv.mkDerivation rec {
     "-Dgtk_doc=true"
   ];
 
-  doCheck = true;
+  # Seems to get stuck sometimes.
+  # https://github.com/NixOS/nixpkgs/issues/119288
+  #doCheck = true;
 
   passthru = {
     updateScript = gnome3.updateScript {
