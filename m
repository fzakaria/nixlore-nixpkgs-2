From: "Arjan Schrijver" <github@anymore.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ntfy-sh: build node dependencies with nodejs_18
Date: Fri, 05 May 2023 20:42:03 +0000
Message-ID: <230188.patch.a05f8cfe25e3@nixpkgs.nixlore.dev>
In-Reply-To: <230188@nixpkgs.nixlore.dev>
References: <230188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230188/commits/a05f8cfe25e3fb93fb95fe8ffb499832994e9934
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ntfy-sh/generate-dependencies.sh | 3 +--
 pkgs/tools/misc/ntfy-sh/node-composition.nix     | 2 +-
 2 files changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/ntfy-sh/generate-dependencies.sh b/pkgs/tools/misc/ntfy-sh/generate-dependencies.sh
index 83e2e2b7b420..e4d791836813 100755
--- a/pkgs/tools/misc/ntfy-sh/generate-dependencies.sh
+++ b/pkgs/tools/misc/ntfy-sh/generate-dependencies.sh
@@ -3,9 +3,8 @@
 ROOT="$(realpath "$(dirname -- "$(readlink -f -- "${BASH_SOURCE[0]}")")"/../../../..)"
 
 $(nix-build $ROOT -A  nodePackages.node2nix --no-out-link)/bin/node2nix \
-  --nodejs-14 \
+  --nodejs-18 \
   --node-env ../../../development/node-packages/node-env.nix \
-  --development \
   --output node-packages.nix \
   --composition node-composition.nix
 # removed temporarily because of https://github.com/svanderburg/node2nix/issues/312
diff --git a/pkgs/tools/misc/ntfy-sh/node-composition.nix b/pkgs/tools/misc/ntfy-sh/node-composition.nix
index f8182c1e6e59..a8d0b3e075a5 100644
--- a/pkgs/tools/misc/ntfy-sh/node-composition.nix
+++ b/pkgs/tools/misc/ntfy-sh/node-composition.nix
@@ -2,7 +2,7 @@
 
 {pkgs ? import <nixpkgs> {
     inherit system;
-  }, system ? builtins.currentSystem, nodejs ? pkgs."nodejs_14"}:
+  }, system ? builtins.currentSystem, nodejs ? pkgs."nodejs_18"}:
 
 let
   nodeEnv = import ../../../development/node-packages/node-env.nix {
