From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/virtualization/docker/default.nix
Date: Tue, 12 Oct 2021 14:06:39 +0000
Message-ID: <141366.patch.93ce08f883b4@nixpkgs.nixlore.dev>
In-Reply-To: <141366@nixpkgs.nixlore.dev>
References: <141366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141366/commits/93ce08f883b4f05bc1340036b0dd338335de8e65
X-GitHub-Login: babariviere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/docker/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
index 9bf8d9dae5e8..8345b2b42d76 100644
--- a/pkgs/applications/virtualization/docker/default.nix
+++ b/pkgs/applications/virtualization/docker/default.nix
@@ -118,8 +118,8 @@ rec {
         ++ optional (libseccomp != null) "seccomp";
     });
 
-    plugins = optionals (buildxSupport) [ docker-buildx ]
-      ++ optionals (composeSupport) [ docker-compose_2 ];
+    plugins = optionals buildxSupport [ docker-buildx ]
+      ++ optionals composeSupport [ docker-compose_2 ];
     pluginsRef = symlinkJoin { name = "docker-plugins"; paths = plugins; };
   in
     buildGoPackage ((optionalAttrs (!clientOnly) {
