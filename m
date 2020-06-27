From: "Fabian Geiselhart" <me@f4814n.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] platformio-udev-rules: init at 4.3.4
Date: Sat, 27 Jun 2020 18:18:02 +0000
Message-ID: <91679.patch.86bb4cc3c83b@nixpkgs.nixlore.dev>
In-Reply-To: <91679@nixpkgs.nixlore.dev>
References: <91679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91679/commits/86bb4cc3c83b564639d6bc4dafd34bc3de0edba7
X-GitHub-Login: f4814
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/platformio-udev-rules/default.nix   | 31 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/os-specific/linux/platformio-udev-rules/default.nix

diff --git a/pkgs/os-specific/linux/platformio-udev-rules/default.nix b/pkgs/os-specific/linux/platformio-udev-rules/default.nix
new file mode 100644
index 000000000000..1157465c8219
--- /dev/null
+++ b/pkgs/os-specific/linux/platformio-udev-rules/default.nix
@@ -0,0 +1,31 @@
+{ stdenv, fetchFromGitHub }:
+
+let
+  pname = "platformio-udev-rules";
+  version = "4.3.4";
+in stdenv.mkDerivation {
+  inherit version pname;
+
+  src = fetchFromGitHub {
+    owner = "platformio";
+    repo = "platformio-core";
+    rev = "v${version}";
+    sha256 = "0vf2j79319ypr4yrdmx84853igkb188sjfvlxgw06rlsvsm3kacq";
+  };
+
+  installPhase = ''
+    mkdir -p $out/lib/udev/rules.d
+    install -D scripts/99-platformio-udev.rules $out/lib/udev/rules.d/99-platformio.rules
+  '';
+
+  dontBuild = true;
+  dontConfigure = true;
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/platformio/platformio-core";
+    description = "Udev rules for PlatformIO";
+    platforms = platforms.linux;
+    license = licenses.asl20;
+    maintainers = with maintainers; [ f4814n ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9c02a70aa210..5a46e229968a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6019,6 +6019,8 @@ in
   platformioPackages = dontRecurseIntoAttrs (callPackage ../development/arduino/platformio { });
   platformio = platformioPackages.platformio-chrootenv;
 
+  platformio-udev-rules = callPackage ../os-specific/linux/platformio-udev-rules { };
+
   platinum-searcher = callPackage ../tools/text/platinum-searcher { };
 
   playbar2 = libsForQt5.callPackage ../applications/audio/playbar2 { };
