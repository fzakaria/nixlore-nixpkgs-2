From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] python3Packages.torch: add missing install_requires
Date: Tue, 21 Mar 2023 01:29:52 +0000
Message-ID: <222273.patch.a9faf1b9efee@nixpkgs.nixlore.dev>
In-Reply-To: <222273@nixpkgs.nixlore.dev>
References: <222273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222273/commits/a9faf1b9efee58458e0174e696471a7db3ff97ed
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
