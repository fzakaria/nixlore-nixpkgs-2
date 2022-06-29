From: "Kier Davis" <me@kierdavis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] freesweep: enable parallel build
Date: Wed, 29 Jun 2022 13:43:42 +0000
Message-ID: <179571.patch.b1b7d683c602@nixpkgs.nixlore.dev>
In-Reply-To: <179571@nixpkgs.nixlore.dev>
References: <179571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179571/commits/b1b7d683c602af1cefa71c7fb60c05376c0539d9
X-GitHub-Login: kierdavis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/freesweep/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/games/freesweep/default.nix b/pkgs/games/freesweep/default.nix
index b94b1fda062b..7fe48d1baf00 100644
--- a/pkgs/games/freesweep/default.nix
+++ b/pkgs/games/freesweep/default.nix
@@ -19,6 +19,8 @@ stdenv.mkDerivation rec {
     configureFlags="$configureFlags --with-prefsdir=$out/share"
   '';
 
+  enableParallelBuilding = true;
+
   installPhase = ''
     runHook preInstall
     install -D -m 0555 freesweep $out/bin/freesweep
