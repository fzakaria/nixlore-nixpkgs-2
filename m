From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 72/88] xorg.libX11: patch CVE-2023-3138
Date: Sun, 18 Jun 2023 16:12:11 +0000
Message-ID: <238445.patch.35b558153d2e@nixpkgs.nixlore.dev>
In-Reply-To: <238445@nixpkgs.nixlore.dev>
References: <238445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238445/commits/35b558153d2e81a77091b8fddd60c7684c33deb7
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://lists.x.org/archives/xorg-announce/2023-June/003406.html
(For nixpkgs master we instead updated via PR #238116.)
---
 pkgs/servers/x11/xorg/overrides.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
index 26eb39d31b9a..3e11e622e07a 100644
--- a/pkgs/servers/x11/xorg/overrides.nix
+++ b/pkgs/servers/x11/xorg/overrides.nix
@@ -81,6 +81,13 @@ self: super:
   });
 
   libX11 = super.libX11.overrideAttrs (attrs: {
+    patches = attrs.patches or [] ++ [
+      (fetchpatch { # https://lists.x.org/archives/xorg-announce/2023-June/003406.html
+        name = "cve-2023-3138.patch";
+        url = "https://gitlab.freedesktop.org/xorg/lib/libx11/-/commit/304a654a0d57bf0f00d8998185f0360332cfa36c.diff";
+        sha256 = "N16RimC2KHOH7ucQODYOc1+EPPffZxr7nINT+7yv6oc=";
+      })
+    ];
     outputs = [ "out" "dev" "man" ];
     configureFlags = attrs.configureFlags or []
       ++ malloc0ReturnsNullCrossFlag;
