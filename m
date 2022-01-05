From: "puzzlewolf" <mail@nora.pink>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] thunderbird-sequoia: init 91.4.1+1.2.1
Date: Wed, 05 Jan 2022 11:42:24 +0000
Message-ID: <153590.patch.afb9ca6df4a6@nixpkgs.nixlore.dev>
In-Reply-To: <153590@nixpkgs.nixlore.dev>
References: <153590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153590/commits/afb9ca6df4a6d547c99a5272737ba9feca4e4e6d
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #150808.
---
 .../mailreaders/thunderbird/sequoia.nix       | 46 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/applications/networking/mailreaders/thunderbird/sequoia.nix

diff --git a/pkgs/applications/networking/mailreaders/thunderbird/sequoia.nix b/pkgs/applications/networking/mailreaders/thunderbird/sequoia.nix
new file mode 100644
index 000000000000..a37b20d115eb
--- /dev/null
+++ b/pkgs/applications/networking/mailreaders/thunderbird/sequoia.nix
@@ -0,0 +1,46 @@
+{ lib, thunderbird, sequoia-octopus-librnp }:
+let
+  originalPackage = thunderbird;
+
+  # We use `overrideAttrs` instead of defining a new `mkDerivation` to keep
+  # the original package's `output`, `passthru`, and so on.
+  thunderbird-sequoia = originalPackage.overrideAttrs (old: rec {
+    pname = "thunderbird-sequoia";
+    version = "${old.version}+${sequoia-octopus-librnp.version}";
+
+    meta = with lib; {
+      description = "Thunderbird with the Sequoia OpenPGP backend";
+      homepage = "https://gitlab.com/sequoia-pgp/sequoia-octopus-librnp";
+      license = old.meta.license;
+      maintainers = with maintainers; [ puzzlewolf ];
+    };
+
+    propagatedBuildInputs = [
+      sequoia-octopus-librnp
+    ];
+
+    buildCommand = ''
+      cp -a "${originalPackage}" "$out"
+
+      # Replace librnp.so
+      chmod +w $out/lib/thunderbird
+      rm $out/lib/thunderbird/librnp.so
+      ln -s ${sequoia-octopus-librnp}/lib/libsequoia_octopus_librnp.so \
+        $out/lib/thunderbird/librnp.so
+      chmod -w $out/lib/thunderbird
+
+      # Thunderbird looks for shared libraries in the same directory as its binary,
+      # so we need to fix the wrappers to run the binary from this derivation
+      # so that it actually finds new librnp.so.
+      chmod +w $out/bin
+      for file in \
+        "$out/bin/thunderbird" "$out/bin/.thunderbird-wrapped_" "$out/bin/.thunderbird-old"
+      do
+        substituteInPlace "$file" --replace "${originalPackage}" "$out"
+      done
+      chmod -w $out/bin
+    '';
+
+  });
+in
+thunderbird-sequoia
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dd74fedb2266..8c6455311be3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28868,6 +28868,8 @@ with pkgs;
     };
   });
 
+  thunderbird-sequoia = callPackage ../applications/networking/mailreaders/thunderbird/sequoia.nix { };
+
   thunderbird-unwrapped = thunderbirdPackages.thunderbird;
   thunderbird = wrapThunderbird thunderbird-unwrapped { };
   thunderbird-wayland = wrapThunderbird thunderbird-unwrapped { forceWayland = true; };
