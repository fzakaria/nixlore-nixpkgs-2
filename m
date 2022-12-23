From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/24] python311Packages.tensorflow-bin: Disable
Date: Fri, 23 Dec 2022 02:39:55 +0000
Message-ID: <207364.patch.cf0c2c6fb255@nixpkgs.nixlore.dev>
In-Reply-To: <207364@nixpkgs.nixlore.dev>
References: <207364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207364/commits/cf0c2c6fb255d2769d921e68ae6c3f36698e54d1
X-GitHub-Login: luizirber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream does not support 3.11 yet and as such has not provided any
compatible wheels.
---
 pkgs/development/python-modules/tensorflow/bin.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/tensorflow/bin.nix b/pkgs/development/python-modules/tensorflow/bin.nix
index 96f54632069e..7a2d29b75c7c 100644
--- a/pkgs/development/python-modules/tensorflow/bin.nix
+++ b/pkgs/development/python-modules/tensorflow/bin.nix
@@ -49,6 +49,9 @@ in buildPythonPackage {
   inherit (packages) version;
   format = "wheel";
 
+  # Python 3.11 still unsupported
+  disabled = pythonAtLeast "3.11";
+
   src = let
     pyVerNoDot = lib.strings.stringAsChars (x: if x == "." then "" else x) python.pythonVersion;
     platform = if stdenv.isDarwin then "mac" else "linux";
