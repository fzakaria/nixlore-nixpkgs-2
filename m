From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] dbqn: jdk is always a native build input
Date: Tue, 05 Oct 2021 10:53:01 +0000
Message-ID: <140601.patch.2095ac86a31a@nixpkgs.nixlore.dev>
In-Reply-To: <140601@nixpkgs.nixlore.dev>
References: <140601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140601/commits/2095ac86a31a7553eb784125d4b54bb539b8a447
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We always need to execute javac on the build platform, so it has to be
native. The produced .jar should be platform independent, so it can
later be executed on the host platform.

Later, `${lib.getBin jdk}` will use the jdk from pkgsHostTarget (since
this is the default case in the splicing logic) which can be executed on
the host platform — exactly what we want.

Of course this is theoretical, since some dependencies of dbqn don't
cross compile in nixpkgs at the moment.
---
 pkgs/development/interpreters/bqn/dzaima-bqn/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/bqn/dzaima-bqn/default.nix b/pkgs/development/interpreters/bqn/dzaima-bqn/default.nix
index c99a49c82f9b..661057585f9e 100644
--- a/pkgs/development/interpreters/bqn/dzaima-bqn/default.nix
+++ b/pkgs/development/interpreters/bqn/dzaima-bqn/default.nix
@@ -17,11 +17,10 @@ stdenv.mkDerivation rec {
     sha256 = "1nzqgwpjawcky85mfrz5izs9lfb3aqlm96dc8syrxhgg20xrziwx";
   };
 
-  buildInputs = lib.optional (!buildNativeImage) jdk;
-
   nativeBuildInputs = [
     makeWrapper
-  ] ++ lib.optional buildNativeImage jdk;
+    jdk
+  ];
 
   dontConfigure = true;
 
