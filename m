From: =?utf-8?q?Lars_P=C3=B6schel?= <poeschell+nixos@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rauc: Fix directory for dbus policy file
Date: Thu, 08 Jul 2021 08:51:40 +0000
Message-ID: <129623.patch.279e0d46fd9b@nixpkgs.nixlore.dev>
In-Reply-To: <129623@nixpkgs.nixlore.dev>
References: <129623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129623/commits/279e0d46fd9b3bdd3e790eead51a353271af3b6b
X-GitHub-Login: poeschel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The policy file for dbus was installed in

share/dbus-1/systemd.d

But dbus picks up files in

share/dbus-1/system.d

This is fixed and rauc is able to register at the system dbus now.
---
 pkgs/tools/misc/rauc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/rauc/default.nix b/pkgs/tools/misc/rauc/default.nix
index 41183a2f6e1e..667ce3cabe41 100644
--- a/pkgs/tools/misc/rauc/default.nix
+++ b/pkgs/tools/misc/rauc/default.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
   configureFlags = [
     "--with-systemdunitdir=${placeholder "out"}/lib/systemd/system"
     "--with-dbusinterfacesdir=${placeholder "out"}/share/dbus-1/interfaces"
-    "--with-dbuspolicydir=${placeholder "out"}/share/dbus-1/systemd.d"
+    "--with-dbuspolicydir=${placeholder "out"}/share/dbus-1/system.d"
     "--with-dbussystemservicedir=${placeholder "out"}/share/dbus-1/system-services"
   ];
 
