From: "Dacio Romero" <dacioromero@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] move disabled to below version, use pythonOlder
Date: Sun, 19 Feb 2023 01:54:48 +0000
Message-ID: <217060.patch.33f834312c27@nixpkgs.nixlore.dev>
In-Reply-To: <217060@nixpkgs.nixlore.dev>
References: <217060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217060/commits/33f834312c27f11f1e781dac4468c0af6f3039b0
X-GitHub-Login: dacioromero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/syndom/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/syndom/default.nix b/pkgs/development/python-modules/syndom/default.nix
index 9aa93b6cd978..71ff9e8bc050 100644
--- a/pkgs/development/python-modules/syndom/default.nix
+++ b/pkgs/development/python-modules/syndom/default.nix
@@ -4,16 +4,17 @@
 , pkg-config
 , meson
 , ninja
-, isPy3k
 , pugixml
 , fmt
 , html-tidy
 , pybind11
+, pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "syndom";
   version = "unstable-2023-03-25";
+  disabled = pythonOlder "3.6";
 
   format = "other";
 
@@ -24,9 +25,6 @@ buildPythonPackage rec {
     sha256 = "sha256-fOlE9CsNcmGkVBXaqYHxLDWB8voeRp46+dZYIJIwg7o=";
   };
 
-  # Python 2.x is not supported.
-  disabled = !isPy3k;
-
   nativeBuildInputs = [
     meson
     ninja
