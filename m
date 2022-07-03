From: =?utf-8?q?Anselm_Sch=C3=BCler?= <mail@anselmschueler.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deno: fix build
Date: Sun, 03 Jul 2022 21:32:39 +0000
Message-ID: <180050.patch.941756bbe4bd@nixpkgs.nixlore.dev>
In-Reply-To: <180050@nixpkgs.nixlore.dev>
References: <180050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180050/commits/941756bbe4bde818c5e1809f83713631921d40a1
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/deno/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/web/deno/default.nix b/pkgs/development/web/deno/default.nix
index 6c01bd969988..2ad6305f808a 100644
--- a/pkgs/development/web/deno/default.nix
+++ b/pkgs/development/web/deno/default.nix
@@ -29,7 +29,7 @@ rustPlatform.buildRustPackage rec {
   postPatch = ''
     # upstream uses lld on aarch64-darwin for faster builds
     # within nix lld looks for CoreFoundation rather than CoreFoundation.tbd and fails
-    substituteInPlace .cargo/config --replace '"-C", "link-arg=-fuse-ld=lld"' ""
+    substituteInPlace .cargo/config.toml --replace '"-C", "link-arg=-fuse-ld=lld"' ""
   '';
 
   # Install completions post-install
