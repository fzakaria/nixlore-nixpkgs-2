From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] poweralertd: patchPhase -> postPatch
Date: Mon, 07 Aug 2023 12:22:23 +0000
Message-ID: <247728.patch.ab27e86763f4@nixpkgs.nixlore.dev>
In-Reply-To: <247728@nixpkgs.nixlore.dev>
References: <247728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247728/commits/ab27e86763f46d490f2f9957e6efff9fbc3582c1
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To make sure that people can apply patches in their overlays. In fact
that's what I wanted to do and I was pretty confused why my patch
didn't work.

(cherry picked from commit c5a6679de1a79a115e9bbc658450b164753f37ce)
---
 pkgs/tools/misc/poweralertd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/poweralertd/default.nix b/pkgs/tools/misc/poweralertd/default.nix
index 4121b0712bd7..58d54f5707ba 100644
--- a/pkgs/tools/misc/poweralertd/default.nix
+++ b/pkgs/tools/misc/poweralertd/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
     sha256 = "19rw9q4pcqw56nmzjfglfikzx5wwjl4n08awwdhg0jy1k0bm3dvp";
   };
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace meson.build --replace "systemd.get_pkgconfig_variable('systemduserunitdir')" "'${placeholder "out"}/lib/systemd/user'"
   '';
 
