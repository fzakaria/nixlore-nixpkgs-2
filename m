From: "Pablo Ovelleiro Corral" <mail@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] airsonic-advanced: init at 11.0.0-SNAPSHOT.20211116202136
Date: Thu, 18 Nov 2021 09:57:54 +0000
Message-ID: <146476.patch.e2f9f5ce2dd0@nixpkgs.nixlore.dev>
In-Reply-To: <146476@nixpkgs.nixlore.dev>
References: <146476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146476/commits/e2f9f5ce2dd0322785d4ffbd17e7c27e0ce73696
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/airsonic-advanced.nix             | 29 +++++++++++++++++++
 nixos/tests/all-tests.nix                     |  1 +
 .../misc/airsonic-advanced/default.nix        | 28 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 4 files changed, 60 insertions(+)
 create mode 100644 nixos/tests/airsonic-advanced.nix
 create mode 100644 pkgs/servers/misc/airsonic-advanced/default.nix

diff --git a/nixos/tests/airsonic-advanced.nix b/nixos/tests/airsonic-advanced.nix
new file mode 100644
index 000000000000..edeed2ac1c0e
--- /dev/null
+++ b/nixos/tests/airsonic-advanced.nix
@@ -0,0 +1,29 @@
+import ./make-test-python.nix ({ pkgs, ... }: {
+  name = "airsonic";
+  meta = with pkgs.lib.maintainers; { maintainers = [ sumnerevans ]; };
+
+  machine = { pkgs, ... }: {
+    services.airsonic = {
+      enable = true;
+      maxMemory = 800;
+      war = "${pkgs.airsonic-advanced}/webapps/airsonic.war";
+    };
+
+    # Airsonic is a Java application, and unfortunately requires a significant
+    # amount of memory.
+    virtualisation.memorySize = 1024;
+  };
+
+  testScript = ''
+    def airsonic_is_up(_) -> bool:
+        return machine.succeed("curl --fail http://localhost:4040/login")
+
+
+    machine.start()
+    machine.wait_for_unit("airsonic.service")
+    machine.wait_for_open_port(4040)
+
+    with machine.nested("Waiting for UI to work"):
+        retry(airsonic_is_up)
+  '';
+})
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 985dbd3b6767..726ebbdc0208 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -25,6 +25,7 @@ in
   acme = handleTest ./acme.nix {};
   agda = handleTest ./agda.nix {};
   airsonic = handleTest ./airsonic.nix {};
+  airsonic-advanced = handleTest ./airsonic-advanced.nix {};
   amazon-init-shell = handleTest ./amazon-init-shell.nix {};
   apparmor = handleTest ./apparmor.nix {};
   atd = handleTest ./atd.nix {};
diff --git a/pkgs/servers/misc/airsonic-advanced/default.nix b/pkgs/servers/misc/airsonic-advanced/default.nix
new file mode 100644
index 000000000000..34475df5f02e
--- /dev/null
+++ b/pkgs/servers/misc/airsonic-advanced/default.nix
@@ -0,0 +1,28 @@
+{ lib, stdenv, fetchurl, nixosTests }:
+
+stdenv.mkDerivation rec {
+  pname = "airsonic-advanced";
+  version = "11.0.0-SNAPSHOT.20211116202136";
+
+  src = fetchurl {
+    url = "https://github.com/airsonic/airsonic-advanced/releases/tag/${version}/airsonic.war";
+    sha256 = "0la7px07gw1s4hfbw4x22nd31x2ddqbpr3kfkg6f4i2grh3218mh";
+  };
+
+  buildCommand = ''
+    mkdir -p "$out/webapps"
+    cp "$src" "$out/webapps/airsonic.war"
+  '';
+
+  passthru.tests = {
+    airsonic-starts = nixosTests.airsonic-advanced;
+  };
+
+  meta = with lib; {
+    description = "Personal media streamer";
+    homepage = "https://github.com/airsonic-advanced/airsonic-advanced";
+    license = lib.licenses.gpl3;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ disassembler pinpox ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 98fcdc25492f..ee45cb0bad27 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -919,6 +919,8 @@ with pkgs;
 
   airsonic = callPackage ../servers/misc/airsonic { };
 
+  airsonic-advanced = callPackage ../servers/misc/airsonic-advanced { };
+
   airspy = callPackage ../applications/radio/airspy { };
 
   airspyhf = callPackage ../applications/radio/airspyhf { };
