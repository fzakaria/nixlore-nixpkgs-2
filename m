From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] doc/default.nix: make the manual build on more than one core
Date: Wed, 12 Apr 2023 17:27:33 +0000
Message-ID: <225921.patch.94f1d7b0a205@nixpkgs.nixlore.dev>
In-Reply-To: <225921@nixpkgs.nixlore.dev>
References: <225921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225921/commits/94f1d7b0a2052b676e1f03e3a023e9c43fa766fb
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's build the manual with more than one core.  Maybe people will
take better care of it now that it is less painful to build.
---
 doc/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/doc/default.nix b/doc/default.nix
index ac405c379038..f100d2015113 100644
--- a/doc/default.nix
+++ b/doc/default.nix
@@ -16,6 +16,8 @@ in pkgs.stdenv.mkDerivation {
 
   src = pkgs.nix-gitignore.gitignoreSource [] ./.;
 
+  enableParallelBuilding = true;
+
   postPatch = ''
     ln -s ${doc-support} ./doc-support/result
   '';
