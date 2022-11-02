From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bazarr: make it nix-shell friendly
Date: Wed, 02 Nov 2022 11:12:05 +0000
Message-ID: <199146.patch.5e1efae3e858@nixpkgs.nixlore.dev>
In-Reply-To: <199146@nixpkgs.nixlore.dev>
References: <199146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199146/commits/5e1efae3e858d9639998e14c291fbbe936de916d
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the final python3 interpreter as build input, instead of setting it
up as part of the install phase. This allows hacking on bazarr straight
from `nix-shell -A bazarr`.
---
 pkgs/servers/bazarr/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/bazarr/default.nix b/pkgs/servers/bazarr/default.nix
index ae7e4b868882..4d6b53a94fe8 100644
--- a/pkgs/servers/bazarr/default.nix
+++ b/pkgs/servers/bazarr/default.nix
@@ -11,15 +11,16 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-ClVHThhcf4QkYhgJevTKroBe0z0YZX83qKFB0thH6eM=";
   };
 
-  nativeBuildInputs = [ unzip makeWrapper ];
+  nativeBuildInputs = [
+    unzip
+    makeWrapper
+    (python3.withPackages (ps: [ ps.lxml ps.numpy ps.gevent ps.gevent-websocket ]))
+  ];
 
   installPhase = ''
     mkdir -p $out/{bin,share/${pname}-${version}}
     cp -r * $out/share/${pname}-${version}
-    makeWrapper "${
-      (python3.withPackages
-        (ps: [ ps.lxml ps.numpy ps.gevent ps.gevent-websocket ])).interpreter
-    }" \
+    makeWrapper "$(command -v python3)" \
       $out/bin/bazarr \
       --add-flags "$out/share/${pname}-${version}/bazarr.py" \
       --suffix PATH : ${lib.makeBinPath [ unrar ffmpeg ]}
