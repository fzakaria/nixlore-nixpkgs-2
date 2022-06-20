From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/41] set enableParallelBuilding=false
Date: Mon, 20 Jun 2022 12:25:49 +0000
Message-ID: <178320.patch.36450a8787f9@nixpkgs.nixlore.dev>
In-Reply-To: <178320@nixpkgs.nixlore.dev>
References: <178320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178320/commits/36450a8787f94748ec22cbd22bde54f963007f6b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/koreader/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/misc/koreader/default.nix b/pkgs/applications/misc/koreader/default.nix
index 5f9716310cd9..80f2515e8c5e 100644
--- a/pkgs/applications/misc/koreader/default.nix
+++ b/pkgs/applications/misc/koreader/default.nix
@@ -185,6 +185,9 @@ in stdenv.mkDerivation {
   dontUseCmakeConfigure = true;
   dontUseCmakeBuildDir = true;
 
+  # nativeBuildInputs=[cmake] enables this; we must re-disable it
+  enableParallelBuilding = false;
+
   makeFlags = [
     "PARALLEL_JOBS=$NIX_BUILD_CORES"
   ];
