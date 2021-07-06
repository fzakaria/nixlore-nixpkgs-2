From: =?utf-8?q?Lars_P=C3=B6schel?= <poeschell+nixos@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rauc: Provide systemd service file
Date: Tue, 06 Jul 2021 07:57:34 +0000
Message-ID: <129410.patch.3e92c6bec061@nixpkgs.nixlore.dev>
In-Reply-To: <129410@nixpkgs.nixlore.dev>
References: <129410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129410/commits/3e92c6bec061407519d7c35cbb9b678eada57971
X-GitHub-Login: poeschel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The rauc daemon could not be started because the systemd service file
was missing. This also prevented the DBus Interface to be usable.
We now provide the standard service file from rauc.
---
 pkgs/tools/misc/rauc/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/rauc/default.nix b/pkgs/tools/misc/rauc/default.nix
index 663768c1507c..41183a2f6e1e 100644
--- a/pkgs/tools/misc/rauc/default.nix
+++ b/pkgs/tools/misc/rauc/default.nix
@@ -35,6 +35,7 @@ stdenv.mkDerivation rec {
   buildInputs = [ curl dbus glib json-glib openssl ];
 
   configureFlags = [
+    "--with-systemdunitdir=${placeholder "out"}/lib/systemd/system"
     "--with-dbusinterfacesdir=${placeholder "out"}/share/dbus-1/interfaces"
     "--with-dbuspolicydir=${placeholder "out"}/share/dbus-1/systemd.d"
     "--with-dbussystemservicedir=${placeholder "out"}/share/dbus-1/system-services"
