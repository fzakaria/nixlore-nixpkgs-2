From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] circus: 0.16.1 -> 0.18.0
Date: Wed, 12 Jul 2023 09:56:25 +0000
Message-ID: <243040.patch.f7c359ec485a@nixpkgs.nixlore.dev>
In-Reply-To: <243040@nixpkgs.nixlore.dev>
References: <243040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243040/commits/f7c359ec485a1cb79fb983487b48ba55077172c7
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/circus/default.nix | 24 +++++-------------------
 1 file changed, 5 insertions(+), 19 deletions(-)

diff --git a/pkgs/tools/networking/circus/default.nix b/pkgs/tools/networking/circus/default.nix
index 2fca65a32c7b..86ec0a95ac97 100644
--- a/pkgs/tools/networking/circus/default.nix
+++ b/pkgs/tools/networking/circus/default.nix
@@ -1,36 +1,22 @@
 { lib, python3, fetchPypi }:
 
 let
-  python = python3.override {
-    self = python;
-    packageOverrides = self: super: {
-      tornado = super.tornado_4;
-    };
-  };
-
-  inherit (python.pkgs) buildPythonApplication iowait psutil pyzmq tornado mock six;
+  inherit (python3.pkgs) buildPythonApplication psutil pyzmq tornado;
 in
 
 buildPythonApplication rec {
   pname = "circus";
-  version = "0.16.1";
+  version = "0.18.0";
+  format = "flit";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "0paccmqwgard2l0z7swcc3nwc418l9b4mfaddb4s31bpnqg02z6x";
+    hash = "sha256-GTzoIk4GjO1mckz0gxBvtmdLUaV1g6waDn7Xp+6Mcas=";
   };
 
-  postPatch = ''
-    # relax version restrictions to fix build
-    substituteInPlace setup.py \
-      --replace "pyzmq>=13.1.0,<17.0" "pyzmq>13.1.0"
-  '';
-
-  nativeCheckInputs = [ mock ];
-
   doCheck = false; # weird error
 
-  propagatedBuildInputs = [ iowait psutil pyzmq tornado six ];
+  propagatedBuildInputs = [ psutil pyzmq tornado ];
 
   meta = with lib; {
     description = "A process and socket manager";
