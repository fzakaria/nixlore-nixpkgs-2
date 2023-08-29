From: "Luiz Ferraz" <luiz@lferraz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xorg.xrandr: Add mainProgram metadata
Date: Tue, 29 Aug 2023 00:29:03 +0000
Message-ID: <252058.patch.dfd1342013c2@nixpkgs.nixlore.dev>
In-Reply-To: <252058@nixpkgs.nixlore.dev>
References: <252058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252058/commits/dfd1342013c23ed949df294366381ee83a819f2f
X-GitHub-Login: Fryuni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix warning described in https://github.com/NixOS/nixpkgs/issues/249169
---
 pkgs/servers/x11/xorg/overrides.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
index edfa0e879450a..66f4b11cfdcf5 100644
--- a/pkgs/servers/x11/xorg/overrides.nix
+++ b/pkgs/servers/x11/xorg/overrides.nix
@@ -979,6 +979,9 @@ self: super:
     postInstall = ''
       rm $out/bin/xkeystone
     '';
+    meta = attrs.meta // {
+      mainProgram = "xrandr";
+    };
   });
 
   xset = super.xset.overrideAttrs (attrs: {
