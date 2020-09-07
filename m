From: "mucaho" <mucaho@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protege: init at 5.5.0
Date: Mon, 07 Sep 2020 15:08:59 +0000
Message-ID: <97365.patch.ffcea2fdfbd6@nixpkgs.nixlore.dev>
In-Reply-To: <97365@nixpkgs.nixlore.dev>
References: <97365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97365/commits/ffcea2fdfbd63d6d8ccfcf62c36722708eac15ff
X-GitHub-Login: mucaho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/logic/protege/default.nix         | 62 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/applications/science/logic/protege/default.nix

diff --git a/pkgs/applications/science/logic/protege/default.nix b/pkgs/applications/science/logic/protege/default.nix
new file mode 100644
index 000000000000..e131bdd17ff2
--- /dev/null
+++ b/pkgs/applications/science/logic/protege/default.nix
@@ -0,0 +1,62 @@
+{ lib
+, stdenv
+, fetchzip
+, jre8
+, makeWrapper
+, makeDesktopItem
+, desktop-file-utils
+, iconConvTools
+}:
+
+stdenv.mkDerivation rec {
+  pname = "protege";
+  version = "5.5.0";
+
+  src = fetchzip {
+    url = "https://github.com/protegeproject/protege-distribution/releases/download/v${version}/Protege-${version}-platform-independent.zip";
+    sha256 = "1v82ph1pqvnc1qynhiapzw0jwm9rphsb580lc96zwsvhrr0wd690";
+  };
+
+  nativeBuildInputs = [ makeWrapper desktop-file-utils iconConvTools ];
+
+  desktopItem = makeDesktopItem {
+    name = pname;
+    exec = pname;
+    desktopName = "Protege";
+    genericName = meta.description;
+    comment = meta.description;
+    categories = "Development;";
+    icon = pname;
+    extraEntries = ''
+      StartupWMClass=${pname}
+    '';
+  };
+
+  # we need to patch the run.sh located in the extracted sources, note the deliberate whitespace!
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/src
+    mv * $out/src
+
+    substituteInPlace $out/src/run.sh \
+      --replace 'java ' "${jre8}/bin/java "
+    mkdir -p $out/bin
+    makeWrapper $out/src/run.sh $out/bin/${pname}
+
+    mkdir -p $out/share
+    ${desktopItem.buildCommand}
+    icoFileToHiColorTheme $out/src/app/Protege.ico $pname $out
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Ontology editor and framework for building intelligent systems";
+    license = lib.licenses.bsd2;
+    platforms = lib.platforms.unix;
+    homepage = "https://protege.stanford.edu";
+    downloadPage = "https://github.com/protegeproject/protege-distribution/releases";
+    changelog = "https://github.com/protegeproject/protege-distribution/releases/tag/v${version}";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9871ce90b53f..d10db1fc4829 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25161,6 +25161,8 @@ in
 
   protonmail-bridge = callPackage ../applications/networking/protonmail-bridge { };
 
+  protege = callPackage ../applications/science/logic/protege { };
+
   protonvpn-cli = callPackage ../applications/networking/protonvpn-cli { };
 
   protonvpn-gui = callPackage ../applications/networking/protonvpn-gui { };
