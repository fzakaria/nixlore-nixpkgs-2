From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/27] pythonPackages.mutagen: disable python2, abandoned
Date: Tue, 16 Jun 2020 20:05:36 +0000
Message-ID: <90636.patch.f6626b6842fa@nixpkgs.nixlore.dev>
In-Reply-To: <90636@nixpkgs.nixlore.dev>
References: <90636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90636/commits/f6626b6842fa500134297cb14e765a06f889f48b
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mutagen/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/mutagen/default.nix b/pkgs/development/python-modules/mutagen/default.nix
index 4aacc0891db3..9494d2c84a66 100644
--- a/pkgs/development/python-modules/mutagen/default.nix
+++ b/pkgs/development/python-modules/mutagen/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, isPy27
 , fetchpatch
 , hypothesis
 , pycodestyle
@@ -13,6 +14,7 @@
 buildPythonPackage rec {
   pname = "mutagen";
   version = "1.44.0";
+  disabled = isPy27; # abandoned
 
   src = fetchPypi {
     inherit pname version;
