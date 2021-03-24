From: "endorama" <endorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] go-task: remove postInstall hook
Date: Wed, 24 Mar 2021 10:49:36 +0000
Message-ID: <117455.patch.a77a27495411@nixpkgs.nixlore.dev>
In-Reply-To: <117455@nixpkgs.nixlore.dev>
References: <117455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117455/commits/a77a274954112da1e11d585d3ed4b35bb7d0651c
X-GitHub-Login: endorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed in #116555 the `postInstall` hook renaming the executable to `go-task` is not needed anymore and can be safely removed.

After this commit the `go-task` executable will be available as `task`.
---
 pkgs/development/tools/go-task/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/tools/go-task/default.nix b/pkgs/development/tools/go-task/default.nix
index b9241174eadc..22c9a052b705 100644
--- a/pkgs/development/tools/go-task/default.nix
+++ b/pkgs/development/tools/go-task/default.nix
@@ -21,10 +21,6 @@ buildGoModule rec {
     "-ldflags=-s -w -X main.version=${version}"
   ];
 
-  postInstall = ''
-    mv $out/bin/task $out/bin/go-task
-  '';
-
   meta = with lib; {
     homepage = "https://taskfile.dev/";
     description = "A task runner / simpler Make alternative written in Go";
