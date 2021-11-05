From: "legendofmiracles" <legendofmiracles@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] python3Packages.smbus-cffi: fix cross-compilation
Date: Fri, 05 Nov 2021 10:31:38 +0000
Message-ID: <144730.patch.15018497c40c@nixpkgs.nixlore.dev>
In-Reply-To: <144730@nixpkgs.nixlore.dev>
References: <144730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144730/commits/15018497c40cbfa0efef4e9985273a60c2bfd479
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/smbus-cffi/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/smbus-cffi/default.nix b/pkgs/development/python-modules/smbus-cffi/default.nix
index 6715cfd60d95..ffb22d1c4b42 100644
--- a/pkgs/development/python-modules/smbus-cffi/default.nix
+++ b/pkgs/development/python-modules/smbus-cffi/default.nix
@@ -24,6 +24,8 @@ buildPythonPackage rec {
     })
   ];
 
+  propagatedNativeBuildInputs = [ cffi ];
+
   propagatedBuildInputs = [ cffi ];
 
   installCheckPhase = ''
