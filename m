From: =?utf-8?q?Dani=C3=ABl_de_Kok?= <me@danieldk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python37Packages.tensorflow-bin: mark broken
Date: Tue, 25 Aug 2020 13:45:52 +0000
Message-ID: <96288.patch.74ade52bdb21@nixpkgs.nixlore.dev>
In-Reply-To: <96288@nixpkgs.nixlore.dev>
References: <96288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96288/commits/74ade52bdb21538f06dc65337d3fd6b32b98425a
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tensorflow/1/bin.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/tensorflow/1/bin.nix b/pkgs/development/python-modules/tensorflow/1/bin.nix
index 9bd2bc78437a..2e5844f849de 100644
--- a/pkgs/development/python-modules/tensorflow/1/bin.nix
+++ b/pkgs/development/python-modules/tensorflow/1/bin.nix
@@ -116,6 +116,9 @@ in buildPythonPackage {
     platforms = [ "x86_64-linux" "x86_64-darwin" ];
     # Python 2.7 build uses different string encoding.
     # See https://github.com/NixOS/nixpkgs/pull/37044#issuecomment-373452253
-    broken = stdenv.isDarwin && !isPy3k;
+    # broken = stdenv.isDarwin && !isPy3k;
+
+    # Marked as broken on 2020-08-25. Will be removed.
+    broken = true;
   };
 }
