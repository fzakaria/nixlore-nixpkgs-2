From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/73] haskellPackages.language-docker: use sdist
Date: Wed, 19 May 2021 12:43:19 +0000
Message-ID: <123682.patch.fa700b55d128@nixpkgs.nixlore.dev>
In-Reply-To: <123682@nixpkgs.nixlore.dev>
References: <123682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123682/commits/fa700b55d1282e90f23b36134476b0796abf33d5
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream issue has been resolved and the current hackage sdist does
include everything necessary for running its test suite.
---
 .../haskell-modules/configuration-common.nix         | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 0b451dd98432..09a1af083fb1 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1869,18 +1869,6 @@ self: super: {
   gi-gtk-declarative = doJailbreak super.gi-gtk-declarative;
   gi-gtk-declarative-app-simple = doJailbreak super.gi-gtk-declarative-app-simple;
 
-  # Test assets missing from sdist
-  # https://github.com/hadolint/language-docker/issues/63
-  language-docker = overrideSrc super.language-docker {
-    src = pkgs.fetchFromGitHub {
-      owner = "hadolint";
-      repo = "language-docker";
-      rev = "refs/tags/${super.language-docker.version}";
-      sha256 = "06263jy538ni31vms5pzggmh64fyk62cv3lxnvkc6gylb94kljb8";
-      name = "language-docker-${super.language-docker.version}-source";
-    };
-  };
-
   # 2021-05-09: Restrictive bound on hspec-golden. Dep removed in newer versions.
   tomland = assert super.tomland.version == "1.3.2.0"; doJailbreak super.tomland;
 
