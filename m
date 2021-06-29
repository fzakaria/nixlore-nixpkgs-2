From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/33] python3: only enable LTO for 64bit builds
Date: Tue, 29 Jun 2021 14:50:00 +0000
Message-ID: <128634.patch.d57fe3547d5a@nixpkgs.nixlore.dev>
In-Reply-To: <128634@nixpkgs.nixlore.dev>
References: <128634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128634/commits/d57fe3547d5a8d15af224309d005c420dcc0a1ff
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avoid failures with 32bit builds:
```
cc1: error: LTO support has not been enabled in this configuration
```
---
 pkgs/development/interpreters/python/cpython/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index 4ee67a452fea..842d132fd44c 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -42,7 +42,8 @@
 # enableNoSemanticInterposition is a subset of the enableOptimizations flag that doesn't harm reproducibility.
 , enableNoSemanticInterposition ? true
 # enableLTO is a subset of the enableOptimizations flag that doesn't harm reproducibility.
-, enableLTO ? true
+# enabling LTO on 32bit arch causes downstream packages to fail when linking
+, enableLTO ? stdenv.is64bit
 , reproducibleBuild ? true
 , pythonAttr ? "python${sourceVersion.major}${sourceVersion.minor}"
 }:
