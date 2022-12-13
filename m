From: "Daniel Thwaites" <danthwaites30@btinternet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coreboot-configurator: fix exec path in desktop file
Date: Tue, 13 Dec 2022 20:06:49 +0000
Message-ID: <205959.patch.4b8c218e7734@nixpkgs.nixlore.dev>
In-Reply-To: <205959@nixpkgs.nixlore.dev>
References: <205959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205959/commits/4b8c218e773478650c5c1dcc85d27f2be275d2d5
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/coreboot-configurator/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/misc/coreboot-configurator/default.nix b/pkgs/tools/misc/coreboot-configurator/default.nix
index bed689651a4b..923b7d55cae3 100644
--- a/pkgs/tools/misc/coreboot-configurator/default.nix
+++ b/pkgs/tools/misc/coreboot-configurator/default.nix
@@ -33,6 +33,11 @@ stdenv.mkDerivation {
       --replace '/usr/sbin/nvramtool' '${nvramtool}/bin/nvramtool'
   '';
 
+  postFixup = ''
+    substituteInPlace $out/share/applications/coreboot-configurator.desktop \
+      --replace '/usr/bin/coreboot-configurator' 'coreboot-configurator'
+  '';
+
   meta = with lib; {
     description = "A simple GUI to change settings in Coreboot's CBFS";
     homepage = "https://support.starlabs.systems/kb/guides/coreboot-configurator";
