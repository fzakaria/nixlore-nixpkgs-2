From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] multitail: Remove makeFlags to let this pkg compile on darwin
Date: Sun, 11 Sep 2022 08:45:39 +0000
Message-ID: <190755.patch.7f35140d1c0b@nixpkgs.nixlore.dev>
In-Reply-To: <190755@nixpkgs.nixlore.dev>
References: <190755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190755/commits/7f35140d1c0b54495f36c8f34d4694bba7dcbed5
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/tools/misc/multitail/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/tools/misc/multitail/default.nix b/pkgs/tools/misc/multitail/default.nix
index 1163de09eea2..aa808612a849 100644
--- a/pkgs/tools/misc/multitail/default.nix
+++ b/pkgs/tools/misc/multitail/default.nix
@@ -15,8 +15,6 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ ncurses ];
 
-  makeFlags = lib.optionals stdenv.isDarwin [ "-f" "makefile.macosx" ];
-
   installPhase = ''
     mkdir -p $out/bin
     cp bin/multitail $out/bin
