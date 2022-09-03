From: "Yorick" <yorickvanpelt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python/hooks: add `deps` attr for `pythonNamespacesHook`
Date: Sat, 03 Sep 2022 13:32:27 +0000
Message-ID: <189603.patch.3a8f792b3f31@nixpkgs.nixlore.dev>
In-Reply-To: <189603@nixpkgs.nixlore.dev>
References: <189603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189603/commits/3a8f792b3f31577c67bba43639654382dd720b1d
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/interpreters/python/hooks/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
index ca445afce3c1..37221990d8fa 100644
--- a/pkgs/development/interpreters/python/hooks/default.nix
+++ b/pkgs/development/interpreters/python/hooks/default.nix
@@ -109,6 +109,7 @@ in rec {
   pythonNamespacesHook = callPackage ({ findutils }:
     makeSetupHook {
       name = "python-namespaces-hook.sh";
+      deps = [ findutils ];
       substitutions = {
         inherit pythonSitePackages findutils;
       };
