From: "Jakub Pravda" <jakub.pravda@blindspot.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] questdb: init at 7.1.3
Date: Thu, 25 May 2023 20:44:05 +0000
Message-ID: <234069.patch.0cddbe54736b@nixpkgs.nixlore.dev>
In-Reply-To: <234069@nixpkgs.nixlore.dev>
References: <234069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234069/commits/0cddbe54736bf0a4bf918d1c16b02189a1644a41
X-GitHub-Login: jakub-pravda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/questdb/default.nix | 37 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/servers/nosql/questdb/default.nix

diff --git a/pkgs/servers/nosql/questdb/default.nix b/pkgs/servers/nosql/questdb/default.nix
new file mode 100644
index 000000000000..a250f3c560f6
--- /dev/null
+++ b/pkgs/servers/nosql/questdb/default.nix
@@ -0,0 +1,37 @@
+{ fetchurl, jdk17_headless, lib, makeWrapper, stdenv }:
+
+let
+  jre = jdk17_headless;
+in
+stdenv.mkDerivation rec {
+  pname = "questdb";
+  version = "7.1.3";
+
+  src = fetchurl {
+    url = "https://github.com/questdb/questdb/releases/download/${version}/questdb-${version}-no-jre-bin.tar.gz";
+    sha256 = "lB3h8HRQaQwdTtxxjHNfYrDXY3UULSSrM74OCGgLoMc=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/share/java
+    cp questdb.sh $out/bin
+    cp questdb.jar $out/share/java
+
+    ln -s $out/share/java/questdb.jar $out/bin
+    wrapProgram $out/bin/questdb.sh --set JAVA_HOME "${jre}"
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "high-performance, open-source SQL database for applications in financial services, IoT, machine learning, DevOps and observability";
+    homepage = "https://questdb.io/";
+    license = licenses.asl20;
+    maintainers = [ maintainers.jacfal ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f23b163942b8..8b981db6e4a9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26147,6 +26147,8 @@ with pkgs;
 
   qremotecontrol-server = libsForQt5.callPackage ../servers/misc/qremotecontrol-server { };
 
+  questdb = callPackage ../servers/nosql/questdb { };
+
   rabbitmq-server = callPackage ../servers/amqp/rabbitmq-server {
     inherit (darwin.apple_sdk.frameworks) AppKit Carbon Cocoa;
     elixir = elixir_1_14;
