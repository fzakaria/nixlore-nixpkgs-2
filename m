From: "Kaz Wesley" <keziahw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] (fixup) formatting
Date: Fri, 08 Oct 2021 21:31:59 +0000
Message-ID: <141028.patch.2fd8d5786d79@nixpkgs.nixlore.dev>
In-Reply-To: <141028@nixpkgs.nixlore.dev>
References: <141028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141028/commits/2fd8d5786d796d94fcbbc7d3c61ccb1017b7a871
X-GitHub-Login: kazcw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/misc/lesspipe/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/lesspipe/default.nix b/pkgs/tools/misc/lesspipe/default.nix
index 42e210c5db26..8977f9013959 100644
--- a/pkgs/tools/misc/lesspipe/default.nix
+++ b/pkgs/tools/misc/lesspipe/default.nix
@@ -7,7 +7,9 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ perl ];
   buildInputs = [ perl bash ];
   strictDeps = true;
-  preConfigure = "patchShebangs --build configure";
+  preConfigure = ''
+    patchShebangs --build configure
+  '';
   configureFlags = [ "--shell=${bash}/bin/bash" "--yes" ];
   configurePlatforms = [];
   dontBuild = true;
