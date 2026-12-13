From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] teeworlds: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 09:59:53 +0000
Message-ID: <601765.patch.a9d3fbedcefc@nixpkgs.nixlore.dev>
In-Reply-To: <601765@nixpkgs.nixlore.dev>
References: <601765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601765/commits/a9d3fbedcefcf381b18d1827905ef9d15afbf294
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/teeworlds/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/teeworlds/package.nix b/pkgs/by-name/te/teeworlds/package.nix
index 6808477dbf63..519395df37dd 100644
--- a/pkgs/by-name/te/teeworlds/package.nix
+++ b/pkgs/by-name/te/teeworlds/package.nix
@@ -68,16 +68,19 @@ stdenv.mkDerivation (finalAttrs: {
     # don't seem to be packaged in Nixpkgs, so don't unbundle them.
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     pkg-config
+    python3
   ]
   ++ lib.optionals (buildClient && stdenv.hostPlatform.isLinux) [
     icoutils
   ];
 
   buildInputs = [
-    python3
     lua5_3
     zlib
     wavpack
