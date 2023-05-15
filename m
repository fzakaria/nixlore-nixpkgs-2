From: "harvidsen" <hakon.arvidsen@eviny.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Add package redpanda-console
Date: Mon, 15 May 2023 13:15:28 +0000
Message-ID: <232042.patch.28a4ffb414c3@nixpkgs.nixlore.dev>
In-Reply-To: <232042@nixpkgs.nixlore.dev>
References: <232042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232042/commits/28a4ffb414c316ed197acbb2c01f944da6cf965e
X-GitHub-Login: harvidsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/redpanda/console.nix | 29 +++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/servers/redpanda/console.nix

diff --git a/pkgs/servers/redpanda/console.nix b/pkgs/servers/redpanda/console.nix
new file mode 100644
index 000000000000..623579356a66
--- /dev/null
+++ b/pkgs/servers/redpanda/console.nix
@@ -0,0 +1,29 @@
+{ lib
+, stdenv
+, fetchzip
+}:
+
+stdenv.mkDerivation rec {
+  pname = "redpandaconsole";
+  version = "2.2.3";
+
+  src = fetchzip {
+    url = "https://github.com/redpanda-data/console/releases/download/v${version}/redpanda_console_${version}_linux_64-bit.tar.gz";
+    sha256 = "sha256-ilSQy/8CPh0GpZIAA2w8NPwscNYLfLTdLWIss3f1ET4=";
+    stripRoot = false;
+  };
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    cp redpanda-console $out/bin
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    # TODO: Fill out meta
+    platforms = platforms.linux;
+    disabled = stdenv.isAarch64; # TODO: Enable for other architectures
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7b3278be858b..400ed3b25748 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11711,6 +11711,8 @@ with pkgs;
 
   redpanda = callPackage ../servers/redpanda { };
 
+  redpanda-console = callPackage ../servers/redpanda/console.nix { };
+
   redpanda-rpk = callPackage ../servers/redpanda-rpk { };
 
   redpanda-server = redpanda-rpk.server;
