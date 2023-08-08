From: "maralorn" <mail@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] xorg.libXdmcp: add meta.pkgConfigModules annotation
Date: Tue, 08 Aug 2023 13:07:53 +0000
Message-ID: <247939.patch.09b6e7fb21c8@nixpkgs.nixlore.dev>
In-Reply-To: <247939@nixpkgs.nixlore.dev>
References: <247939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247939/commits/09b6e7fb21c8f901f1c55a7b0422db3679efaa95
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/x11/xorg/overrides.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
index 50f3c297e858..fe00b2feb591 100644
--- a/pkgs/servers/x11/xorg/overrides.nix
+++ b/pkgs/servers/x11/xorg/overrides.nix
@@ -147,6 +147,9 @@ self: super:
 
   libXdmcp = super.libXdmcp.overrideAttrs (attrs: {
     outputs = [ "out" "dev" "doc" ];
+    meta = attrs.meta // {
+      pkgConfigModules = [ "xdmcp" ];
+    };
   });
 
   libXfont = super.libXfont.overrideAttrs (attrs: {
