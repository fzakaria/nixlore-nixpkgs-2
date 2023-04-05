From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] python3Packages.torch: add missing install_requires
Date: Wed, 05 Apr 2023 23:07:34 +0000
Message-ID: <224898.patch.36eba15b319f@nixpkgs.nixlore.dev>
In-Reply-To: <224898@nixpkgs.nixlore.dev>
References: <224898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224898/commits/36eba15b319f252a3f04be32d5755e569e502841
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torch/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
index 3373c3d3d3b2..9f701493f07a 100644
--- a/pkgs/development/python-modules/torch/default.nix
+++ b/pkgs/development/python-modules/torch/default.nix
@@ -12,7 +12,10 @@
   Accelerate, CoreServices, libobjc,
 
   # Propagated build inputs
+  filelock,
   sympy,
+  networkx,
+  jinja2,
   numpy, pyyaml, cffi, click, typing-extensions,
 
   # Unit tests
@@ -285,8 +288,14 @@ in buildPythonPackage rec {
     click
     numpy
     pyyaml
+
+    # From install_requires:
+    filelock
     typing-extensions
     sympy
+    networkx
+    jinja2
+
     # the following are required for tensorboard support
     pillow six future tensorboard protobuf
   ] ++ lib.optionals MPISupport [ mpi ]
