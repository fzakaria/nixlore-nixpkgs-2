From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.pycapnp: fix by moving pkgconfig back to buildInputs
Date: Sun, 01 May 2022 13:53:21 +0000
Message-ID: <171139.patch.2e5eb0d0501b@nixpkgs.nixlore.dev>
In-Reply-To: <171139@nixpkgs.nixlore.dev>
References: <171139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171139/commits/2e5eb0d0501bfc2290fc1eaa9672f8a32be3e200
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #170796.

Partially reverts 30b30332967dc5caadd84c3d5930221e5c7813d6 .
---
 pkgs/development/python-modules/pycapnp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pycapnp/default.nix b/pkgs/development/python-modules/pycapnp/default.nix
index cd2e8f450cd2..2d656ae70735 100644
--- a/pkgs/development/python-modules/pycapnp/default.nix
+++ b/pkgs/development/python-modules/pycapnp/default.nix
@@ -20,9 +20,9 @@ buildPythonPackage rec {
     sha256 = "1xi6df93ggkpmwckwbi356v7m32zv5qry8s45hvsps66dz438kmi";
   };
 
-  nativeBuildInputs = [ cython pkgconfig ];
+  nativeBuildInputs = [ cython ];
 
-  buildInputs = [ capnproto ];
+  buildInputs = [ capnproto pkgconfig ];
 
   # Tests depend on schema_capnp which fails to generate
   doCheck = false;
