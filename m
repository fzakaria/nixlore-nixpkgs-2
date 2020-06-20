From: "Jamie McClymont" <jamie@kwiius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bluez: disable flaky test
Date: Sat, 20 Jun 2020 06:50:26 +0000
Message-ID: <91147.patch.036559e9bd06@nixpkgs.nixlore.dev>
In-Reply-To: <91147@nixpkgs.nixlore.dev>
References: <91147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91147/commits/036559e9bd06d31430bc0f6306b9d520ca87cee2
X-GitHub-Login: JJJollyjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves #91011.
---
 pkgs/os-specific/linux/bluez/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/os-specific/linux/bluez/default.nix b/pkgs/os-specific/linux/bluez/default.nix
index 401ab39bca36..879202d15500 100644
--- a/pkgs/os-specific/linux/bluez/default.nix
+++ b/pkgs/os-specific/linux/bluez/default.nix
@@ -48,6 +48,13 @@ in stdenv.mkDerivation rec {
     substituteInPlace tools/hid2hci.rules \
       --replace /sbin/udevadm ${systemd}/bin/udevadm \
       --replace "hid2hci " "$out/lib/udev/hid2hci "
+
+    # https://github.com/NixOS/nixpkgs/issues/91011
+    # This test is flaky. Automake seemingly only allows specifying either:
+    # * a whitelist of tests to run, or
+    # * a list of tests which must fail
+    # This *sometimes* fails, so we overwrite the test with a file that just causes the test to be marked as skipped:
+    echo 'int main() { return 77; }' > unit/test-midi.c
   '';
 
   configureFlags = [
