From: "Zhaofeng Li" <hello@zhaofeng.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qFlipper: Add plugins to runpath
Date: Fri, 16 Dec 2022 22:29:00 +0000
Message-ID: <206463.patch.4db07616b202@nixpkgs.nixlore.dev>
In-Reply-To: <206463@nixpkgs.nixlore.dev>
References: <206463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206463/commits/4db07616b2023c644e28085162879afe266e0783
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes qFlipper-cli.
---
 pkgs/tools/misc/qflipper/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/misc/qflipper/default.nix b/pkgs/tools/misc/qflipper/default.nix
index 56baf2e6c9bb..8ed7dfee556e 100644
--- a/pkgs/tools/misc/qflipper/default.nix
+++ b/pkgs/tools/misc/qflipper/default.nix
@@ -77,6 +77,10 @@ mkDerivation {
     cat qflipper_common.pri
   '';
 
+  preConfigure = ''
+    export NIX_LDFLAGS_BEFORE="-rpath $out/lib/qFlipper/plugins"
+  '';
+
   postInstall = ''
     mkdir -p $out/bin
     ${lib.optionalString stdenv.isDarwin ''
