From: "Simeon Carstens" <simeon.carstens@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python3Packages.tensorflow-tensorboard: disable for Python 3.10
Date: Fri, 21 Jan 2022 08:10:24 +0000
Message-ID: <156027.patch.a43876176fe7@nixpkgs.nixlore.dev>
In-Reply-To: <156027@nixpkgs.nixlore.dev>
References: <156027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156027/commits/a43876176fe7df59c793db8b367df26bec8b7084
X-GitHub-Login: simeoncarstens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tensorboard is currently not compatible with Python 3.10, but will be
in the next release (https://github.com/tensorflow/tensorboard/issues/5478).
---
 .../python-modules/tensorflow-tensorboard/default.nix          | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/tensorflow-tensorboard/default.nix b/pkgs/development/python-modules/tensorflow-tensorboard/default.nix
index 123c339fea48..ceebad2a4769 100644
--- a/pkgs/development/python-modules/tensorflow-tensorboard/default.nix
+++ b/pkgs/development/python-modules/tensorflow-tensorboard/default.nix
@@ -2,6 +2,7 @@
 , fetchPypi
 , buildPythonPackage
 , pythonOlder
+, pythonAtLeast
 , numpy
 , wheel
 , werkzeug
@@ -24,7 +25,7 @@ buildPythonPackage rec {
   pname = "tensorflow-tensorboard";
   version = "2.6.0";
   format = "wheel";
-  disabled = pythonOlder "3.6";
+  disabled = pythonOlder "3.6" || pythonAtLeast "3.10";
 
   src = fetchPypi {
     pname = "tensorboard";
