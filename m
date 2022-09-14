From: "Arik Grahl" <mail@arik-grahl.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] heketi: init at 10.4.1
Date: Wed, 14 Sep 2022 13:13:19 +0000
Message-ID: <191188.patch.e2a2911095f9@nixpkgs.nixlore.dev>
In-Reply-To: <191188@nixpkgs.nixlore.dev>
References: <191188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191188/commits/e2a2911095f99cc9ba2423450d2dc703fc1dc7f8
X-GitHub-Login: arikgrahl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/heketi/default.nix | 33 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/tools/filesystems/heketi/default.nix

diff --git a/pkgs/tools/filesystems/heketi/default.nix b/pkgs/tools/filesystems/heketi/default.nix
new file mode 100644
index 000000000000..0da654c51783
--- /dev/null
+++ b/pkgs/tools/filesystems/heketi/default.nix
@@ -0,0 +1,33 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+}:
+
+buildGoModule rec {
+  pname = "heketi";
+  version = "10.4.1";
+
+  src = fetchFromGitHub {
+    owner = pname;
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-9XwML6j8Yd48CaPGcnNfTomVSovmsEUEBgc3StUasJ0=";
+  };
+
+  vendorHash = "sha256-TR01Al+/AhAp7tMgnaLQ22ksONbj2+c5GQ1Zp1ikVIU=";
+
+  ldflags = [ "-s" "-w" "-X main.HEKETI_VERSION=${version}" "-X main.HEKETI_CLI_VERSION=${version}" ];
+
+  doCheck = false;
+
+  postInstall = ''
+    mv -v $out/bin/go $out/bin/heketi-cli
+  '';
+
+  meta = with lib; {
+    description = "RESTful-based volume management framework for GlusterFS";
+    homepage = "https://github.com/heketi/heketi";
+    license = with licenses; [ asl20 lgpl3Plus gpl2 ];
+    maintainers = with maintainers; [ arikgrahl ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c094df38748b..33350d0d95d1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1309,6 +1309,8 @@ with pkgs;
 
   headset-charge-indicator = callPackage ../tools/audio/headset-charge-indicator { };
 
+  heketi = callPackage ../tools/filesystems/heketi { };
+
   httm = callPackage ../tools/filesystems/httm { };
 
   kanata = callPackage ../tools/system/kanata { };
