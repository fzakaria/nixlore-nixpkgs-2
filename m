From: "Yorick van Pelt" <yorick@yorickvanpelt.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python/hooks: inject findutils locally using callPackage
Date: Sat, 03 Sep 2022 13:32:26 +0000
Message-ID: <189603.patch.4ffc3694a62b@nixpkgs.nixlore.dev>
In-Reply-To: <189603@nixpkgs.nixlore.dev>
References: <189603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189603/commits/4ffc3694a62b056ead94a89e8f936fd707ec4953
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Example fix: pkgsCross.aarch64-multiplatform.python3.pkgs.jaraco_stream
---
 pkgs/development/interpreters/python/hooks/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
index 5d605b240ad8..ca445afce3c1 100644
--- a/pkgs/development/interpreters/python/hooks/default.nix
+++ b/pkgs/development/interpreters/python/hooks/default.nix
@@ -5,7 +5,6 @@
 , disabledIf
 , isPy3k
 , ensureNewerSourcesForZipFilesHook
-, findutils
 , installShellFiles
 }:
 
@@ -107,7 +106,7 @@ in rec {
       };
     } ./python-imports-check-hook.sh) {};
 
-  pythonNamespacesHook = callPackage ({}:
+  pythonNamespacesHook = callPackage ({ findutils }:
     makeSetupHook {
       name = "python-namespaces-hook.sh";
       substitutions = {
