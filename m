From: "techknowlogick" <techknowlogick@gitea.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tart: init at 0.32.1
Date: Tue, 10 May 2022 20:20:56 +0000
Message-ID: <172380.patch.3350c87b999b@nixpkgs.nixlore.dev>
In-Reply-To: <172380@nixpkgs.nixlore.dev>
References: <172380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172380/commits/3350c87b999bfd4aabc6dd9340fbd6c949c272a1
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/virtualization/tart/default.nix | 32 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/tools/virtualization/tart/default.nix

diff --git a/pkgs/tools/virtualization/tart/default.nix b/pkgs/tools/virtualization/tart/default.nix
new file mode 100644
index 000000000000..f52497dd7378
--- /dev/null
+++ b/pkgs/tools/virtualization/tart/default.nix
@@ -0,0 +1,32 @@
+{ lib, stdenvNoCC, fetchzip }:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "tart";
+  version = "0.32.1";
+
+  src = fetchzip {
+    url = "https://github.com/cirruslabs/${pname}/releases/download/${version}/${pname}.tar.gz";
+    sha256 = "sha256-FzBs8SiWJnceEa16Koj3DpXO96Bjxl/k5YNb/8rp8aI=";
+    stripRoot = false;
+  };
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 tart -t $out/bin
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "macOS VMs on Apple Silicon to use in CI and other automations";
+    homepage = "https://github.com/cirruslabs/tart";
+    license = licenses.agpl3Only;
+    maintainers = with maintainers; [ techknowlogick ];
+    platforms = [ "aarch64-darwin" ];
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 334e409e2da5..8bb38de3c6a3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11243,6 +11243,8 @@ with pkgs;
 
   tarssh = callPackage ../servers/tarssh { };
 
+  tart = callPackage ../tools/virtualization/tart { };
+
   tartan = callPackage ../development/tools/analysis/tartan {};
 
   tartube = callPackage ../applications/video/tartube { };
