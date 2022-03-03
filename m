From: "Erin Kim" <79354991+erinkim4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thermald: disable -Werror
Date: Thu, 03 Mar 2022 04:10:44 +0000
Message-ID: <162568.patch.7ea654576d25@nixpkgs.nixlore.dev>
In-Reply-To: <162568@nixpkgs.nixlore.dev>
References: <162568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162568/commits/7ea654576d25d28af9aa765851a15b1d52bfc596
X-GitHub-Login: oati
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes broken builds due to deprecations in dependencies
---
 pkgs/tools/system/thermald/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/system/thermald/default.nix b/pkgs/tools/system/thermald/default.nix
index eb1e8ab5a346..f2fae161daa8 100644
--- a/pkgs/tools/system/thermald/default.nix
+++ b/pkgs/tools/system/thermald/default.nix
@@ -55,6 +55,7 @@ stdenv.mkDerivation rec {
     "--enable-gtk-doc"
     "--with-dbus-sys-dir=${placeholder "out"}/share/dbus-1/system.d"
     "--with-systemdsystemunitdir=${placeholder "out"}/etc/systemd/system"
+    "--disable-werror"
   ];
 
   preConfigure = "NO_CONFIGURE=1 ./autogen.sh";
