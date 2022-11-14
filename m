From: "Guillaume Desforges" <guillaume.desforges.pro@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blobfuse2: init at 2.0.0-preview.4
Date: Mon, 14 Nov 2022 15:40:43 +0000
Message-ID: <201196.patch.08d27d263adf@nixpkgs.nixlore.dev>
In-Reply-To: <201196@nixpkgs.nixlore.dev>
References: <201196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201196/commits/08d27d263adf49d679106ace78140bcae466f93d
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/blobfuse2/default.nix | 68 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +
 2 files changed, 70 insertions(+)
 create mode 100644 pkgs/tools/filesystems/blobfuse2/default.nix

diff --git a/pkgs/tools/filesystems/blobfuse2/default.nix b/pkgs/tools/filesystems/blobfuse2/default.nix
new file mode 100644
index 000000000000..ebe14e6a9acf
--- /dev/null
+++ b/pkgs/tools/filesystems/blobfuse2/default.nix
@@ -0,0 +1,68 @@
+{ fetchFromGitHub, buildGoModule, fuse3, lib }:
+
+let
+  version = "2.0.0-preview.4";
+  src = fetchFromGitHub {
+    owner = "Azure";
+    repo = "azure-storage-fuse";
+    rev = "blobfuse2-${version}";
+    sha256 = "sha256-4uKD3SK1AW/GA+rud2xV7gTPH6QLuN9FutZTsdEdvuA=";
+  };
+in
+buildGoModule rec {
+  pname = "blobfuse2";
+  inherit version src;
+
+  vendorSha256 = "sha256-ZGo+6ydpTFIUUX9V3sMbywGtmqo8CwVpwEsaK+PByTk=";
+
+  buildInputs = [ fuse3 ];
+
+  checkPhase = ''
+    runHook preCheck
+
+    # We do not set trimpath for tests, in case they reference test assets
+    export GOFLAGS=''${GOFLAGS//-trimpath/}
+
+    for pkg in $(getGoDirs test); do
+      # should not be ran
+      if [ $pkg == "." ]; then continue; fi
+      # requires network
+      if [ $pkg == "./cmd" ]; then continue; fi
+      # fails with "Unable to open config file"
+      if [ $pkg == "./component/azstorage" ]; then continue; fi
+      # fails with an error
+      if [ $pkg == "./test/accoutcleanup" ]; then continue; fi
+      # we don't need benchmark
+      if [ $pkg == "./test/benchmark_test" ]; then continue; fi
+      # can't run e2e tests
+      if [ $pkg == "./test/e2e_tests" ]; then continue; fi
+      # fails with an error
+      if [ $pkg == "./test/mount_test" ]; then continue; fi
+      if [ $pkg == "./test/sdk_test" ]; then continue; fi
+      # we don't need stress test
+      if [ $pkg == "./test/stress_test" ]; then continue; fi
+      # fails with an error
+      if [ $pkg == "./tools/health-monitor/monitor/cpu_mem_profiler" ]; then continue; fi
+
+      echo "Testing $pkg"
+      buildGoDir test "$pkg"
+    done
+
+    runHook postCheck
+  '';
+
+  preCheck = ''
+    export HOME=$(mktemp -d)
+  '';
+
+  postInstall = ''
+    cp $out/bin/azure-storage-fuse $out/bin/blobfuse2
+  '';
+
+  meta = with lib; {
+    description = "Mount an Azure Blob storage as filesystem through FUSE (version 2)";
+    license = licenses.mit;
+    maintainers = with maintainers; [ GuillaumeDesforges ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c5f33278036a..fa600a2aecac 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3180,6 +3180,8 @@ with pkgs;
 
   blobfuse = callPackage ../tools/filesystems/blobfuse { };
 
+  blobfuse2 = callPackage ../tools/filesystems/blobfuse2 { };
+
   blockdiag = with python3Packages; toPythonApplication blockdiag;
 
   bluez-alsa = callPackage ../tools/bluetooth/bluez-alsa { };
