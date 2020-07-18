From: "Matt Huszagh" <huszaghmatt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] vivado: no need to source $stdenv/setup
Date: Sat, 18 Jul 2020 18:58:07 +0000
Message-ID: <93436.patch.8b046d8d70a3@nixpkgs.nixlore.dev>
In-Reply-To: <93436@nixpkgs.nixlore.dev>
References: <93436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93436/commits/8b046d8d70a37422c79a2539ef9afbb30e92a699
X-GitHub-Login: matthuszagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/electronics/vivado/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/science/electronics/vivado/default.nix b/pkgs/applications/science/electronics/vivado/default.nix
index a8d21489cbfb..b3d543a23587 100644
--- a/pkgs/applications/science/electronics/vivado/default.nix
+++ b/pkgs/applications/science/electronics/vivado/default.nix
@@ -51,8 +51,6 @@ stdenv.mkDerivation rec {
   dontUnpack = true;
 
   buildPhase = ''
-    source $stdenv/setup
-
     echo "unpacking $src..."
     mkdir extracted
     tar xzf $src -C extracted --strip-components=1
