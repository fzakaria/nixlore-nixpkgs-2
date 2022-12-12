From: "Ian M. Jones" <ian@ianmjones.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _1password-gui: fix loading libudev
Date: Mon, 12 Dec 2022 21:11:24 +0000
Message-ID: <205839.patch.f6b73e9b6481@nixpkgs.nixlore.dev>
In-Reply-To: <205839@nixpkgs.nixlore.dev>
References: <205839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205839/commits/f6b73e9b64813089cabb9b40ffaaf3c5504ccca4
X-GitHub-Login: ianmjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes 1Password GUI not opening due to dlopen not being able to find
libudev.so.1.
---
 pkgs/applications/misc/1password-gui/linux.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/1password-gui/linux.nix b/pkgs/applications/misc/1password-gui/linux.nix
index 07a7e4b42462..5397e375ce32 100644
--- a/pkgs/applications/misc/1password-gui/linux.nix
+++ b/pkgs/applications/misc/1password-gui/linux.nix
@@ -86,6 +86,7 @@ in stdenv.mkDerivation {
       nspr
       nss
       pango
+      udev
       systemd
     ] + ":${stdenv.cc.cc.lib}/lib64";
     in ''
