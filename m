From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] buildFHSEnv: use bwrap from PATH, in case a wrapper is available
Date: Wed, 11 Oct 2023 10:00:36 +0000
Message-ID: <260404.patch.c6375873ac91@nixpkgs.nixlore.dev>
In-Reply-To: <260404@nixpkgs.nixlore.dev>
References: <260404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260404/commits/c6375873ac9111c5fc087ade11f328badf7f9652
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/build-fhsenv-bubblewrap/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
index 3500e5e9216f..b61efb36cd02 100644
--- a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
+++ b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
@@ -116,6 +116,8 @@ let
 
   indentLines = str: lib.concatLines (map (s: "  " + s) (filter (s: s != "") (lib.splitString "\n" str)));
   bwrapCmd = { initArgs ? "" }: ''
+    export PATH="$PATH:${bubblewrap}/bin"
+
     ignored=(/nix /dev /proc /etc)
     ro_mounts=()
     symlinks=()
@@ -179,8 +181,10 @@ let
       x11_args+=(--ro-bind-try "$local_socket" "$local_socket")
     fi
 
+    # We pick up bwrap from PATH, with the nixpkgs one as a fallback,
+    # in case a setuid version is available ambiently
     cmd=(
-      ${bubblewrap}/bin/bwrap
+      bwrap
       --dev-bind /dev /dev
       --proc /proc
       --chdir "$(pwd)"
