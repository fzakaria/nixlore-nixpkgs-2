From: "Robert Hensing" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] stdenv.md: Call out that genericBuild has correct order
Date: Tue, 01 Feb 2022 15:59:45 +0000
Message-ID: <157715.patch.c9b3d27be060@nixpkgs.nixlore.dev>
In-Reply-To: <157715@nixpkgs.nixlore.dev>
References: <157715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157715/commits/c9b3d27be060e6ae86aab03a6ac0c390a1676e13
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Cole Helbling <cole.e.helbling@outlook.com>
---
 doc/stdenv/stdenv.chapter.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
index 5e2248918753..974f8747936a 100644
--- a/doc/stdenv/stdenv.chapter.md
+++ b/doc/stdenv/stdenv.chapter.md
@@ -325,7 +325,7 @@ This generic command invokes a number of *phases*. Package builds are split into
 
 Each phase can be overridden in its entirety either by setting the environment variable `namePhase` to a string containing some shell commands to be executed, or by redefining the shell function `namePhase`. The former is convenient to override a phase from the derivation, while the latter is convenient from a build script. However, typically one only wants to *add* some commands to a phase, e.g. by defining `postInstall` or `preFixup`, as skipping some of the default actions may have unexpected consequences. The default script for each phase is defined in the file `pkgs/stdenv/generic/setup.sh`.
 
-If you want to run all phases in `nix-shell`, you can invoke `genericBuild` yourself in the interactive shell.
+While inside an interactive `nix-shell`, if you wanted to run all phases in the order they would be run in an actual build, you can invoke `genericBuild` yourself.
 
 ### Controlling phases {#ssec-controlling-phases}
 
