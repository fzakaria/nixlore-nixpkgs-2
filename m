From: "Azure Zanculmarktum" <zanculmarktum@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xorg.libX11: use the absolute path of libXcursor.so.1
Date: Mon, 19 Oct 2020 11:54:07 +0000
Message-ID: <101064.patch.7934b3f77341@nixpkgs.nixlore.dev>
In-Reply-To: <101064@nixpkgs.nixlore.dev>
References: <101064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101064/commits/7934b3f773413a592c8bff3dba71bf4bcc286464
X-GitHub-Login: zanculmarktum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/24137
---
 pkgs/servers/x11/xorg/overrides.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
index 018b44a663dd..c636975f1bcd 100644
--- a/pkgs/servers/x11/xorg/overrides.nix
+++ b/pkgs/servers/x11/xorg/overrides.nix
@@ -95,6 +95,9 @@ self: super:
     preConfigure = ''
       sed 's,^as_dummy.*,as_dummy="\$PATH",' -i configure
     '';
+    postPatch = ''
+      substituteInPlace src/CrGlCur.c --replace "libXcursor.so.1" "${self.libXcursor}/lib/libXcursor.so.1"
+    '';
     postInstall =
       ''
         # Remove useless DocBook XML files.
