From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gutenprint-bin: deprecate phases
Date: Mon, 02 Aug 2021 19:21:40 +0000
Message-ID: <132446.patch.b3cda4163a0a@nixpkgs.nixlore.dev>
In-Reply-To: <132446@nixpkgs.nixlore.dev>
References: <132446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132446/commits/b3cda4163a0a53ceb83cab26258c234c4ee1e6c4
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/drivers/gutenprint/bin.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/misc/drivers/gutenprint/bin.nix b/pkgs/misc/drivers/gutenprint/bin.nix
index 58b77cb91071..891421d3312c 100644
--- a/pkgs/misc/drivers/gutenprint/bin.nix
+++ b/pkgs/misc/drivers/gutenprint/bin.nix
@@ -34,7 +34,9 @@ stdenv.mkDerivation {
 
   buildInputs = [ rpm cpio ];
 
-  phases = "buildPhase";
+  dontUnpack = true;
+  dontInstall = true;
+  dontFixup = true;
 
   libPath = lib.makeLibraryPath [ stdenv.cc.cc zlib ];
 
