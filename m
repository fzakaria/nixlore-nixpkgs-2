From: "squalus" <squalus@squalus.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mosh: support cross compile
Date: Sun, 03 Apr 2022 18:41:01 +0000
Message-ID: <167062.patch.93dd7a21ae17@nixpkgs.nixlore.dev>
In-Reply-To: <167062@nixpkgs.nixlore.dev>
References: <167062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167062/commits/93dd7a21ae174695b6d55cbbdc0d9fb063eb8787
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/mosh/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/mosh/default.nix b/pkgs/tools/networking/mosh/default.nix
index e87b550aa6fe..7823b7eb9096 100644
--- a/pkgs/tools/networking/mosh/default.nix
+++ b/pkgs/tools/networking/mosh/default.nix
@@ -11,11 +11,12 @@ stdenv.mkDerivation rec {
     sha256 = "05hjhlp6lk8yjcy59zywpf0r6s0h0b9zxq0lw66dh9x8vxrhaq6s";
   };
 
-  nativeBuildInputs = [ autoreconfHook pkg-config makeWrapper ];
-  buildInputs = [ protobuf ncurses zlib openssl bash-completion ]
-    ++ (with perlPackages; [ perl IOTty ])
+  nativeBuildInputs = [ autoreconfHook pkg-config makeWrapper protobuf ];
+  buildInputs = [ protobuf ncurses zlib openssl bash-completion perlPackages.perl ]
     ++ lib.optional withUtempter libutempter;
 
+  strictDeps = true;
+
   enableParallelBuilding = true;
 
   patches = [
