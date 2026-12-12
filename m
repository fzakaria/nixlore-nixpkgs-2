From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] epic5: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 20:21:16 +0000
Message-ID: <601524.patch.2d3deb8385b5@nixpkgs.nixlore.dev>
In-Reply-To: <601524@nixpkgs.nixlore.dev>
References: <601524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601524/commits/2d3deb8385b5795a3de0d0c6184500dbe5608d7f
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ep/epic5/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ep/epic5/package.nix b/pkgs/by-name/ep/epic5/package.nix
index ae822e72a2b7..e6e6c176a35a 100644
--- a/pkgs/by-name/ep/epic5/package.nix
+++ b/pkgs/by-name/ep/epic5/package.nix
@@ -33,8 +33,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   configureFlags = [
     "--with-ipv6"
+    # Ruby to embed, otherwise searched in PATH
+    "--with-ruby=${lib.getExe ruby}"
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     perl
   ];
