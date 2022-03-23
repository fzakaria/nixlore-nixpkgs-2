From: "Zhaofeng Li" <hello@zhaofeng.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] klipper: Copy config examples and docs to output
Date: Wed, 23 Mar 2022 06:02:44 +0000
Message-ID: <165386.patch.315a3c69cd09@nixpkgs.nixlore.dev>
In-Reply-To: <165386@nixpkgs.nixlore.dev>
References: <165386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165386/commits/315a3c69cd09d838569383566faf99b406c370b5
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They are used by Moonraker.
---
 pkgs/servers/klipper/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/servers/klipper/default.nix b/pkgs/servers/klipper/default.nix
index e2932c16a109..490bb9c9e094 100644
--- a/pkgs/servers/klipper/default.nix
+++ b/pkgs/servers/klipper/default.nix
@@ -36,6 +36,11 @@ stdenv.mkDerivation rec {
     mkdir -p $out/lib/klipper
     cp -r ./* $out/lib/klipper
 
+    # Moonraker expects `config_examples` and `docs` to be available
+    # under `klipper_path`
+    cp -r $src/docs $out/lib/docs
+    cp -r $src/config $out/lib/config
+
     chmod 755 $out/lib/klipper/klippy.py
     runHook postInstall
   '';
