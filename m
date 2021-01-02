From: "Michael Weiss" <dev.primeos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] chromium: Set use_vaapi=!stdenv.isAarch64 for M87
Date: Sat, 02 Jan 2021 15:40:20 +0000
Message-ID: <108231.patch.269658558cde@nixpkgs.nixlore.dev>
In-Reply-To: <108231@nixpkgs.nixlore.dev>
References: <108231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108231/commits/269658558cde3e097a767fa46081c4fc212554f8
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've removed that option in 063b3699083 but forgot that M87 still
defaults to use_vaapi=false.

(cherry picked from commit fb0239c654411e10070f455f7f2539450327a1a1)
---
 pkgs/applications/networking/browsers/chromium/common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index 79d366261422..01a64a39a74c 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -216,6 +216,7 @@ let
       is_official_build = true;
       is_debug = false;
 
+      use_vaapi = !stdenv.isAarch64; # TODO: Remove once M88 is released
       proprietary_codecs = false;
       use_sysroot = false;
       use_gnome_keyring = gnomeKeyringSupport;
