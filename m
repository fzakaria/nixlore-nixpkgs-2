From: "John Shaffer" <jshaffer2112@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Add git nativeBuildInput
Date: Thu, 14 Oct 2021 00:22:32 +0000
Message-ID: <141588.patch.54837b6d05db@nixpkgs.nixlore.dev>
In-Reply-To: <141588@nixpkgs.nixlore.dev>
References: <141588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141588/commits/54837b6d05dbd329e0135eda220cfa213029b28a
X-GitHub-Login: john-shaffer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/carve/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/carve/default.nix b/pkgs/development/tools/carve/default.nix
index e0835c0bec8d..79787f92790f 100644
--- a/pkgs/development/tools/carve/default.nix
+++ b/pkgs/development/tools/carve/default.nix
@@ -1,4 +1,4 @@
-{ clojure, fetchFromGitHub, lib, graalvm11-ce, stdenv }:
+{ clojure, fetchFromGitHub, git, lib, graalvm11-ce, stdenv }:
 
 stdenv.mkDerivation rec {
   pname = "carve";
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
     sha256 = "1yijjxhkl4hln4f2q2z20bpwmqn5brsi8l0iw8968nmh9s9qy1vq";
   };
 
-  nativeBuildInputs = [ clojure graalvm11-ce ];
+  nativeBuildInputs = [ clojure git graalvm11-ce ];
 
   buildPhase = ''
     runHook preBuild
