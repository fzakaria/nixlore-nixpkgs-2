From: "messemar" <martin-messer@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/16] doc: checkpointBuild: fix wording
Date: Thu, 07 Apr 2022 09:50:25 +0000
Message-ID: <167670.patch.0d6d654f3683@nixpkgs.nixlore.dev>
In-Reply-To: <167670@nixpkgs.nixlore.dev>
References: <167670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167670/commits/0d6d654f3683e58495c04c10d13319df52a59034
X-GitHub-Login: messemar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Hensing <roberth@users.noreply.github.com>
---
 doc/build-helpers/special/checkpoint-build.section.md | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/doc/build-helpers/special/checkpoint-build.section.md b/doc/build-helpers/special/checkpoint-build.section.md
index afdf78ebf3c9..e5889a05be16 100644
--- a/doc/build-helpers/special/checkpoint-build.section.md
+++ b/doc/build-helpers/special/checkpoint-build.section.md
@@ -6,17 +6,17 @@ For hermeticity, Nix derivations do not allow any state to carry over between bu
 
 However, we can tell Nix explicitly what the previous build state was, by representing that previous state as a derivation output. This allows the passed build state to be used for an incremental build.
 
-To build a derivation based on build checkpoints, the following steps needs to be fullfilled:
-    * - run prepareCheckpointBuild on the desired derivation
-    *   e.G `checkpointArtifacts = (pkgs.checkpointBuildTools.prepareCheckpointBuild pkgs.virtualbox);`
-    * - change something you want in the sources of the package( e.G using source override)
+To change a normal derivation to a checkpoint based build, these steps must be taken:
+  * apply `prepareCheckpointBuild` on the desired derivation
+    e.g. `checkpointArtifacts = (pkgs.checkpointBuildTools.prepareCheckpointBuild pkgs.virtualbox);`
+  - change something you want in the sources of the package. (e.g. using a source override)
     *   changedVBox = pkgs.virtualbox.overrideAttrs (old: {
     *      src = path/to/vbox/sources;
     *   }
     * - use `mkCheckpointedBuild changedVBox buildOutput`
     * enjoy shorter build times
 
-As Nix has no builtin support for the detection of the previous built derivation, a base version needs to be declared.
+As Nix intentionally has no built-in support for the detection of the previously built derivation, a base version must be declared.
 To create the outputs later used as base version for checkpoint builds, the function `pkgs.checkpointBuildTools.prepareCheckpointBuild` is used.
 The function takes the original derivation as an argument and transforms the output to a base version for an checkpoint build build.
 While doing so, the original output is not created and the installation phase is overwritten to produce the checkpoint artifacts.
