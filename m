From: "Travis Davis" <52011418+TravisDavis-ops@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/tools/wayland/sov/default.nix
Date: Fri, 24 Jun 2022 16:44:57 +0000
Message-ID: <178882.patch.24c7a13fde7c@nixpkgs.nixlore.dev>
In-Reply-To: <178882@nixpkgs.nixlore.dev>
References: <178882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178882/commits/24c7a13fde7c5972fb84e98e568783ca25541685
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/wayland/sov/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/wayland/sov/default.nix b/pkgs/tools/wayland/sov/default.nix
index 4c0222f08061..a9b39e186b73 100644
--- a/pkgs/tools/wayland/sov/default.nix
+++ b/pkgs/tools/wayland/sov/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-6FdZ3UToeIAARxrOqSWBX+ALrlr4s2J0bj9c3l9ZTyQ=";
   };
 
-  prePatch = ''
+  postPatch = ''
     substituteInPlace src/sov/main.c --replace '/usr' $out
   '';
   nativeBuildInputs = [ meson pkg-config wayland-scanner ninja ];
