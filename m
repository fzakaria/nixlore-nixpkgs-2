From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] privacyidea: fix build by pinning factory_boy to 3.2.1
Date: Fri, 01 Sep 2023 14:29:40 +0000
Message-ID: <252789.patch.29264fdeadeb@nixpkgs.nixlore.dev>
In-Reply-To: <252789@nixpkgs.nixlore.dev>
References: <252789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252789/commits/29264fdeadeb08ca1f006ce83e5e0b85bd44fd39
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/privacyidea/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/applications/misc/privacyidea/default.nix b/pkgs/applications/misc/privacyidea/default.nix
index ce6adcef7ff1d..2878b04844634 100644
--- a/pkgs/applications/misc/privacyidea/default.nix
+++ b/pkgs/applications/misc/privacyidea/default.nix
@@ -7,6 +7,8 @@ let
     outputs = lib.filter (x: x != "doc") outputs;
   };
 
+  # Follow issue below for Python 3.11 support
+  # https://github.com/privacyidea/privacyidea/issues/3593
   python3' = python310.override {
     packageOverrides = self: super: {
       django = super.django_3;
@@ -20,6 +22,15 @@ let
         };
         doCheck = false;
       });
+      # version 3.3.0+ does not support SQLAlchemy 1.3
+      factory_boy = super.factory_boy.overridePythonAttrs (oldAttrs: rec {
+        version = "3.2.1";
+        src = oldAttrs.src.override {
+          inherit version;
+          hash = "sha256-qY0newwEfHXrbkq4UIp/gfsD0sshmG9ieRNUbveipV4=";
+        };
+        postPatch = "";
+      });
       # fails with `no tests ran in 1.75s`
       alembic = super.alembic.overridePythonAttrs (lib.const {
         doCheck = false;
@@ -180,6 +191,7 @@ in
 python3'.pkgs.buildPythonPackage rec {
   pname = "privacyIDEA";
   version = "3.8.1";
+  format = "setuptools";
 
   src = fetchFromGitHub {
     owner = pname;
