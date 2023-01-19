From: "Tobias Markus" <tobias@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] braille-printer-app: init at unstable-2022-11-25
Date: Thu, 19 Jan 2023 17:17:51 +0000
Message-ID: <211615.patch.8af064dbfad2@nixpkgs.nixlore.dev>
In-Reply-To: <211615@nixpkgs.nixlore.dev>
References: <211615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211615/commits/8af064dbfad2426f137bd10e1adb6a5e634f2207
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../printing/braille-printer-app/default.nix  | 46 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/applications/printing/braille-printer-app/default.nix

diff --git a/pkgs/applications/printing/braille-printer-app/default.nix b/pkgs/applications/printing/braille-printer-app/default.nix
new file mode 100644
index 000000000000..cc02e246b04b
--- /dev/null
+++ b/pkgs/applications/printing/braille-printer-app/default.nix
@@ -0,0 +1,46 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, autoreconfHook
+, pkg-config
+, cups
+, liblouis
+}:
+
+stdenv.mkDerivation rec {
+  pname = "braille-printer-app";
+  version = "unstable-2022-11-25";
+
+  src = fetchFromGitHub {
+    owner = "OpenPrinting";
+    repo = pname;
+    rev = "9304787c0797c5d99a5a0d17493c9c2b21865bc8";
+    hash = "sha256-kq1zIqp26I5/4De5PxvDEulhlzn5mQ2HnDNzO6H4Dac=";
+  };
+
+  nativeBuildInputs = [ autoreconfHook pkg-config ];
+  buildInputs = [
+    cups
+    liblouis
+  ];
+
+  postConfigure = ''
+    # Patch shebangs of generated build scripts
+    patchShebangs filter
+  '';
+
+  makeFlags = [
+    "CUPS_SERVERBIN=$(out)/lib/cups"
+    "CUPS_DATADIR=$(out)/share/cups"
+    "CUPS_SERVERROOT=$(out)/etc/cups"
+  ];
+
+  meta = with lib; {
+    description = "OpenPrinting Braille Printer Application";
+    homepage = "https://github.com/OpenPrinting/braille-printer-app";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ tmarkus ];
+    platforms = platforms.unix;
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5fc572a2f765..d78ee756efd3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28497,6 +28497,8 @@ with pkgs;
 
   bottles-unwrapped = callPackage ../applications/misc/bottles { };
 
+  braille-printer-app = callPackage ../applications/printing/braille-printer-app { };
+
   brave = callPackage ../applications/networking/browsers/brave { };
 
   break-time = callPackage ../applications/misc/break-time {
