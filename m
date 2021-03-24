From: "endorama" <endorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] go-task: create symlink to previous executable path
Date: Wed, 24 Mar 2021 10:49:37 +0000
Message-ID: <117455.patch.e246ba3fe95d@nixpkgs.nixlore.dev>
In-Reply-To: <117455@nixpkgs.nixlore.dev>
References: <117455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117455/commits/e246ba3fe95d93de55f9e51c4fcbd11202f02a1e
X-GitHub-Login: endorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In order to maintain backward compatibility symlink the `task` executable to `go-task`
---
 pkgs/development/tools/go-task/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/tools/go-task/default.nix b/pkgs/development/tools/go-task/default.nix
index 22c9a052b705..bf29df8292de 100644
--- a/pkgs/development/tools/go-task/default.nix
+++ b/pkgs/development/tools/go-task/default.nix
@@ -20,6 +20,10 @@ buildGoModule rec {
   buildFlagsArray = [
     "-ldflags=-s -w -X main.version=${version}"
   ];
+  
+  postInstall = ''
+    ln -s $out/bin/task $out/bin/go-task
+  '';  
 
   meta = with lib; {
     homepage = "https://taskfile.dev/";
