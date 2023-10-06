From: "April John" <aprl@acab.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mailbase: init at 1.11.1
Date: Fri, 06 Oct 2023 23:40:45 +0000
Message-ID: <259482.patch.3ceb9da0cb5a@nixpkgs.nixlore.dev>
In-Reply-To: <259482@nixpkgs.nixlore.dev>
References: <259482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259482/commits/3ceb9da0cb5a4e3b2787d0a5e6a65555bf6d272d
X-GitHub-Login: aprilthepink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mailreaders/mailbase/default.nix          | 103 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 +
 2 files changed, 105 insertions(+)
 create mode 100644 pkgs/applications/networking/mailreaders/mailbase/default.nix

diff --git a/pkgs/applications/networking/mailreaders/mailbase/default.nix b/pkgs/applications/networking/mailreaders/mailbase/default.nix
new file mode 100644
index 000000000000..2b87cb9db91b
--- /dev/null
+++ b/pkgs/applications/networking/mailreaders/mailbase/default.nix
@@ -0,0 +1,103 @@
+{ stdenv
+, lib
+, fetchurl
+, autoPatchelfHook
+, alsa-lib
+, coreutils
+, db
+, dpkg
+, glib
+, gtk3
+, wrapGAppsHook
+, libkrb5
+, libsecret
+, nss
+, openssl
+, udev
+, xorg
+, mesa
+, libdrm
+, libappindicator
+}:
+
+stdenv.mkDerivation rec {
+  pname = "mailbase";
+  version = "1.11.1";
+
+  src = fetchurl {
+    url = "https://github.com/CutestNekoAqua/Mailbase/releases/download/v1.11.1/mailspring-1.11.0-amd64.deb";
+    hash = "sha256-wywox5vWzN+5Xp2nyUA6rsFnAuU9rc+YNs2z4WygrRs=";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    dpkg
+    wrapGAppsHook
+  ];
+
+  buildInputs = [
+    alsa-lib
+    db
+    glib
+    gtk3
+    libkrb5
+    libsecret
+    nss
+    xorg.libxkbfile
+    xorg.libXdamage
+    xorg.libXScrnSaver
+    xorg.libXtst
+    xorg.libxshmfence
+    mesa
+    libdrm
+  ];
+
+  runtimeDependencies = [
+    coreutils
+    openssl
+    (lib.getLib udev)
+    libappindicator
+  ];
+
+  unpackPhase = ''
+    runHook preUnpack
+
+    dpkg -x $src .
+
+    runHook postUnpack
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{bin,lib}
+    cp -ar ./usr/share $out
+
+    substituteInPlace $out/share/mailspring/resources/app.asar.unpacked/mailsync \
+      --replace dirname ${coreutils}/bin/dirname
+
+    ln -s $out/share/mailspring/mailspring $out/bin/mailspring
+    ln -s ${lib.getLib openssl}/lib/libcrypto.so $out/lib/libcrypto.so.1.0.0
+
+    runHook postInstall
+  '';
+
+  postFixup = /* sh */ ''
+    substituteInPlace $out/share/applications/Mailspring.desktop \
+      --replace Exec=mailspring Exec=$out/bin/mailspring \
+      --replace Name=Mailspring Name=Mailbase
+  '';
+
+  meta = with lib; {
+    description = "A beautiful, fast and maintained fork of Mailspring to fix CVE-2023-4863";
+    longDescription = ''
+      Mailbase is an open-source mail client forked from Mailspring and built with Electron 26.
+      Mailspring's sync engine runs locally, but its source is not open. This fork fixes CVE-2023-4863
+    '';
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ aprl ];
+    homepage = "https://github.com/CutestNekoAqua/Mailbase";
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 358d79cc695e..cc5cdbeba2fb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34123,6 +34123,8 @@ with pkgs;
 
   nqptp = callPackage ../tools/networking/nqptp { };
 
+  mailbase = callPackage ../applications/networking/mailreaders/mailbase { };
+
   mailspring = callPackage ../applications/networking/mailreaders/mailspring { };
 
   memento = libsForQt5.callPackage ../applications/video/memento { };
