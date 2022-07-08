From: "snicket2100" <57048005+snicket2100@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rbfeeder: init at 1.0.8
Date: Fri, 08 Jul 2022 11:33:44 +0000
Message-ID: <180697.patch.571a7e990ee9@nixpkgs.nixlore.dev>
In-Reply-To: <180697@nixpkgs.nixlore.dev>
References: <180697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180697/commits/571a7e990ee993d66f013d704cd30fa1108373d3
X-GitHub-Login: snicket2100
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/rbfeeder/default.nix | 71 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  4 ++
 2 files changed, 75 insertions(+)
 create mode 100644 pkgs/applications/radio/rbfeeder/default.nix

diff --git a/pkgs/applications/radio/rbfeeder/default.nix b/pkgs/applications/radio/rbfeeder/default.nix
new file mode 100644
index 000000000000..7632a25bcc06
--- /dev/null
+++ b/pkgs/applications/radio/rbfeeder/default.nix
@@ -0,0 +1,71 @@
+{ lib, stdenv
+, fetchFromGitHub
+, pkg-config
+, curl
+, glib
+, jansson
+, ncurses
+, protobuf
+, protobufc
+, hackrf
+, libbladeRF
+, libusb1
+, rtl-sdr
+, limesuite
+, DarwinTools
+}:
+
+stdenv.mkDerivation rec {
+  pname = "rbfeeder";
+  version = "1.0.8";
+
+  src = fetchFromGitHub {
+    owner = "airnavsystems";
+    repo = pname;
+    rev = "17a5f65da1b9ca1a01c636eb728ea6db9010b708";
+    sha256 = "sha256-kvgS9d9nCnsuY21WvJyW/GmgPZsU8tuySNaBLP7yQZs=";
+  };
+
+  nativeBuildInputs = [ pkg-config protobufc ] ++ lib.optionals stdenv.isDarwin [ DarwinTools ];
+
+  buildInputs = [
+    curl
+    glib
+    jansson
+    ncurses
+    protobuf
+    hackrf
+    libbladeRF
+    libusb1
+    rtl-sdr
+  ] ++ lib.optional stdenv.isLinux limesuite;
+
+  doCheck = true;
+
+  # make wildcard expansion doesn't seem to notice the
+  # 'rbfeeder.pb-c.c' file generated in 'proto'
+  # so we need to use two make runs
+  preBuild = ''
+    make proto
+  '';
+
+  buildFlags = [ "rbfeeder" ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp -v rbfeeder $out/bin
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "ADS-B client software used by AirNav to decode Mode S messages and send to their processing servers";
+    homepage = "https://github.com/airnavsystems/rbfeeder";
+    license = licenses.gpl2Plus;
+    platforms = platforms.unix;
+    broken = stdenv.isDarwin;
+    maintainers = with maintainers; [ snicket2100 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4b9c2055deea..ee65980c6553 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10015,6 +10015,10 @@ with pkgs;
 
   ratt = callPackage ../applications/misc/ratt { };
 
+  rbfeeder = callPackage ../applications/radio/rbfeeder {
+    inherit (darwin) DarwinTools;
+  };
+
   rc = callPackage ../shells/rc { };
 
   rcon = callPackage ../tools/networking/rcon { };
