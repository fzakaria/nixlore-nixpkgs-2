From: "Brian Leung" <leungbk@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vmime: 0.9.2 -> unstable-2022-03-26
Date: Tue, 16 Aug 2022 05:10:02 +0000
Message-ID: <186893.patch.00ed8857e201@nixpkgs.nixlore.dev>
In-Reply-To: <186893@nixpkgs.nixlore.dev>
References: <186893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186893/commits/00ed8857e20195f161aeea214d2a3f441721b3c9
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed to comply with newer versions of gsasl.
---
 pkgs/development/libraries/vmime/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/vmime/default.nix b/pkgs/development/libraries/vmime/default.nix
index 3f33df66339e..c2b585965b05 100644
--- a/pkgs/development/libraries/vmime/default.nix
+++ b/pkgs/development/libraries/vmime/default.nix
@@ -6,12 +6,14 @@
 
 stdenv.mkDerivation rec {
   pname = "vmime";
-  version = "0.9.2";
+  # XXX: using unstable rev for now to comply with the removal of
+  # deprecated symbols in the latest release of gsasl
+  version = "unstable-2022-03-26";
   src = fetchFromGitHub {
     owner = "kisli";
     repo = "vmime";
-    rev = "v${version}";
-    sha256 = "1304n50ny2av8bagjpgz55ag0nd7m313akm9bb73abjn6h5nzacv";
+    rev = "fc69321d5304c73be685c890f3b30528aadcfeaf";
+    sha256 = "sha256-DUcGQcT7hp5Rs2Z5C8wo+3BYwWqED0KrF3h3vgLiiow=";
   };
 
   buildInputs = [ gsasl gnutls zlib libtasn1 libgcrypt gtk3 ];
