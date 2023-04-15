From: "derjohn" <himself@derjohn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] kadena-chainweaver: init at 2.2.3.0
Date: Sat, 15 Apr 2023 14:08:20 +0000
Message-ID: <226289.patch.24ae448e88c5@nixpkgs.nixlore.dev>
In-Reply-To: <226289@nixpkgs.nixlore.dev>
References: <226289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226289/commits/24ae448e88c5373705e9fdda7c23d8d7d9f1217b
X-GitHub-Login: derjohn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kadena-chainweaver/default.nix            | 66 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 68 insertions(+)
 create mode 100644 pkgs/applications/blockchains/kadena-chainweaver/default.nix

diff --git a/pkgs/applications/blockchains/kadena-chainweaver/default.nix b/pkgs/applications/blockchains/kadena-chainweaver/default.nix
new file mode 100644
index 000000000000..80fd7b19b300
--- /dev/null
+++ b/pkgs/applications/blockchains/kadena-chainweaver/default.nix
@@ -0,0 +1,66 @@
+{ stdenv
+, lib
+, fetchurl
+, makeDesktopItem
+, copyDesktopItems
+, imagemagick
+, writeScript
+, bash
+, dpkg
+}:
+
+stdenv.mkDerivation rec {
+  pname = "kadena-chainweaver";
+  version = "2.2.3";
+  patchlevel = "0";
+
+  src = fetchurl {
+    url = "https://github.com/kadena-io/chainweaver/releases/download/v${version}/${pname}-linux-${version}.${patchlevel}.deb";
+    sha256 = "sha256-+NZt59HBujBcYrlFNH8YR0RFHfpRSD13tYwUmXG0OsA=";
+  };
+
+  nativeBuildInputs = [ dpkg copyDesktopItems imagemagick ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "Kadena Chainweaver";
+      exec = "kadena-chainweaver";
+      icon = "kadena-logo";
+      desktopName = "Kadena Chainweaver ${version}";
+      genericName = "Kadena Chainweaver Blockchain Wallet";
+      categories = [ "Finance"];
+    })
+  ];
+
+  unpackPhase = ''
+    dpkg-deb -x $src .
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    # copy full package, as it's already in LSB directory layout
+    cp -rp usr $out
+
+    # produce icons
+    for n in 16 24 32 48 64 96 128 256; do
+      size=$n"x"$n
+      convert ./usr/share/chainweaver/static/img/kadena_blue_logo.png -resize $size kadena-logo.png
+      install -Dm644 -t $out/share/icons/hicolor/$size/apps kadena-logo.png
+    done;
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Kadena Chainweaver desktop wallet and web-based playground for the Pact language, including support for deployments to backends (blockchains, test servers)";
+    homepage = "https://github.com/kadena-io/chainweaver";
+    sourceProvenance = with sourceTypes; [ binaryBytecode ];
+    # As long as Kadena doesn't add a clear license, we must regard it as unfree (but open-source)
+    # See: https://github.com/kadena-io/chainweaver/commit/54c821d8999e32590aa9a12355c7a4558fa557a0
+    license = licenses.unfreeRedistributable;
+    maintainers = with maintainers; [ derjohn ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 261872100c73..00b09946c9fc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1559,6 +1559,8 @@ with pkgs;
 
   jobber = callPackage ../tools/system/jobber { };
 
+  kadena-chainweaver = callPackage ../applications/blockchains/kadena-chainweaver { };
+
   kanata = callPackage ../tools/system/kanata { };
 
   kanata-with-cmd = kanata.override { withCmd = true; };
