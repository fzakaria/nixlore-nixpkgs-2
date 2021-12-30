From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] docs(datafusion): make comments more accurate
Date: Thu, 30 Dec 2021 17:59:46 +0000
Message-ID: <152763.patch.7e346d9738a4@nixpkgs.nixlore.dev>
In-Reply-To: <152763@nixpkgs.nixlore.dev>
References: <152763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152763/commits/7e346d9738a4795f88f721b319dd1a647f4cc77a
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/datafusion/default.nix        | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/datafusion/default.nix b/pkgs/development/python-modules/datafusion/default.nix
index 7f9e4bba86ad..0f54be727d8c 100644
--- a/pkgs/development/python-modules/datafusion/default.nix
+++ b/pkgs/development/python-modules/datafusion/default.nix
@@ -13,27 +13,24 @@
 , pyarrow
 , pytest
 }:
-
 let
-  # le sigh, the perils of unrelated versions of software living in the
-  # same repo: there's no obvious way to map the top level source repo
+  # le sigh, the perils of unrelated versions of software living in the same
+  # repo: there's no obvious way to map the top level source repo
   # (arrow-datafusion) version to the version of contained repo
   # (arrow-datafusion/python)
   #
-  # A commit hash will do in a pinch, and ultimately the sha256 has
-  # the final say of what the content is when building
+  # A commit hash will do in a pinch, and ultimately the sha256 has the final
+  # say of what the content is when building
   cargoLock = fetchurl {
     url = "https://raw.githubusercontent.com/apache/arrow-datafusion/6.0.0/python/Cargo.lock";
     sha256 = "sha256-xiv3drEU5jOGsEIh0U01ZQ1NBKobxO2ctp4mxy9iigw=";
   };
 
   postUnpack = ''
-    # TODO: apache/arrow-datafusion should ship the Cargo.lock file in the Python package
     cp "${cargoLock}" $sourceRoot/Cargo.lock
     chmod u+w $sourceRoot/Cargo.lock
   '';
 in
-
 buildPythonPackage rec {
   pname = "datafusion";
   version = "0.4.0";
@@ -46,8 +43,11 @@ buildPythonPackage rec {
 
   inherit postUnpack;
 
+  # TODO: remove the patch hacking and postUnpack hooks after
+  # https://github.com/apache/arrow-datafusion/pull/1508 is merged
+  #
   # the lock file isn't up to date as of 6.0.0 so we need to patch the source
-  # lockfile and the vendored cargo deps lockfile :(
+  # lockfile and the vendored cargo deps lockfile
   patches = [ ./Cargo.lock.patch ];
   cargoDeps = rustPlatform.fetchCargoTarball {
     inherit src pname version postUnpack;
