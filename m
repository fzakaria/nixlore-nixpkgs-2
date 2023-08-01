From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/24] python3.pkgs.pypaBuildHook: remove wheel dependency
Date: Tue, 01 Aug 2023 09:30:30 +0000
Message-ID: <246528.patch.c8359513ddb4@nixpkgs.nixlore.dev>
In-Reply-To: <246528@nixpkgs.nixlore.dev>
References: <246528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246528/commits/c8359513ddb448573d4535d54b6384f26c5218ac
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This dependency is only needed for pyproject.toml projects that use
setuptools. Removing this means that wheel can be left out of the
bootstrap chain.

The downside is that every pyproject.toml project that uses setuptools
needs to add wheel to its nativeBuildInputs.
---
 pkgs/development/interpreters/python/hooks/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
index 0453f527eea6..8cc8a5f2eec6 100644
--- a/pkgs/development/interpreters/python/hooks/default.nix
+++ b/pkgs/development/interpreters/python/hooks/default.nix
@@ -62,10 +62,10 @@ in {
       };
     } ./pip-build-hook.sh) {};
 
-  pypaBuildHook = callPackage ({ makePythonHook, build, wheel }:
+  pypaBuildHook = callPackage ({ makePythonHook, build }:
     makePythonHook {
       name = "pypa-build-hook.sh";
-      propagatedBuildInputs = [ build wheel ];
+      propagatedBuildInputs = [ build ];
       substitutions = {
         inherit pythonInterpreter;
       };
