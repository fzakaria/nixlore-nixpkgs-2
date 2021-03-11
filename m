From: "Julien Langlois" <yourstruly@julienlanglois.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] google-chrome: add libva support
Date: Thu, 11 Mar 2021 23:51:03 +0000
Message-ID: <116007.patch.ed0d586941ad@nixpkgs.nixlore.dev>
In-Reply-To: <116007@nixpkgs.nixlore.dev>
References: <116007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116007/commits/ed0d586941ad1ba8e595eeb60586be1e2fd1432b
X-GitHub-Login: jflanglois
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Chrome cannot do hardware video acceleration without libva in its search
path. This just adds libva. Tested against a VP9 video looking at
chrome://media-internals and intel_gpu_top.
---
 .../networking/browsers/google-chrome/default.nix             | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/networking/browsers/google-chrome/default.nix b/pkgs/applications/networking/browsers/google-chrome/default.nix
index c5e5aff77e01..bc5922222aba 100644
--- a/pkgs/applications/networking/browsers/google-chrome/default.nix
+++ b/pkgs/applications/networking/browsers/google-chrome/default.nix
@@ -39,6 +39,9 @@
 
 , gsettings-desktop-schemas
 , gnome3
+
+# For video acceleration via VA-API (--enable-features=VaapiVideoDecoder)
+, libvaSupport ? true, libva
 }:
 
 with lib;
@@ -63,6 +66,7 @@ let
     kerberos libdrm mesa coreutils
     libxkbcommon wayland
   ] ++ optional pulseSupport libpulseaudio
+    ++ optional libvaSupport libva
     ++ [ gtk3 ];
 
   suffix = if channel != "stable" then "-" + channel else "";
