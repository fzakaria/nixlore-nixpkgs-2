From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/33] lib/systems: replicate cygwin/msvc parsing hack when unparsing
Date: Wed, 31 May 2023 16:53:49 +0000
Message-ID: <235230.patch.d43029cf4520@nixpkgs.nixlore.dev>
In-Reply-To: <235230@nixpkgs.nixlore.dev>
References: <235230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235230/commits/d43029cf4520812d5bd64635f58602ed53386516
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For almost a decade nixpkgs has parsed `*-*-{cygwin,msvc}` as being
ABIs for a common kernel (windows), rather than as kernels.  It
isn't really reasonable to change nixpkgs' handling at this point,
so this commit replicates the special-case hack when unparsing, in
order to ensure that `(unparse . parse)==id`.
---
 lib/systems/parse.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index b69ad669e187..f43b9065b7eb 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -507,7 +507,15 @@ rec {
                           gnuNetBSDDefaultExecFormat cpu != kernel.execFormat)
         kernel.execFormat.name;
     optAbi = lib.optionalString (abi != abis.unknown) "-${abi.name}";
-  in "${cpu.name}-${vendor.name}-${kernelName kernel}${optExecFormat}${optAbi}";
+  in
+    # gnu-config considers "mingw32" and "cygwin" to be kernels.
+    # This is obviously bogus, which is why nixpkgs has historically
+    # parsed them differently.  However for regression testing
+    # reasons (see lib/tests/triples.nix) we need to replicate this
+    # quirk when unparsing in order to round-trip correctly.
+    if      abi == abis.cygnus        then "${cpu.name}-${vendor.name}-cygwin"
+    else if kernel == kernels.windows then "${cpu.name}-${vendor.name}-mingw32"
+    else "${cpu.name}-${vendor.name}-${kernelName kernel}${optExecFormat}${optAbi}";
 
   ################################################################################
 
