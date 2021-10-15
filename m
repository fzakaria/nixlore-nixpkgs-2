From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zephyr-sdk: init at 0.13.1
Date: Fri, 15 Oct 2021 01:24:16 +0000
Message-ID: <141694.patch.50ec7a37cdad@nixpkgs.nixlore.dev>
In-Reply-To: <141694@nixpkgs.nixlore.dev>
References: <141694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141694/commits/50ec7a37cdadbd801cc1984dca129c7b68aabb8b
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../embedded/zephyr-sdk/default.nix           | 49 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/embedded/zephyr-sdk/default.nix

diff --git a/pkgs/development/embedded/zephyr-sdk/default.nix b/pkgs/development/embedded/zephyr-sdk/default.nix
new file mode 100644
index 000000000000..f1f57a879de9
--- /dev/null
+++ b/pkgs/development/embedded/zephyr-sdk/default.nix
@@ -0,0 +1,49 @@
+{ stdenv, lib, fetchurl, python38, which, autoPatchelfHook }:
+
+stdenv.mkDerivation rec {
+  pname = "zephyr-sdk";
+  version = "0.13.1";
+
+  nativeBuildInputs = [
+    python38
+    autoPatchelfHook # We can use normal autopatchelf since all the binaries in sysroots are static
+    which
+  ];
+
+  src =
+    if stdenv.hostPlatform.system == "x86_64-linux" then
+      fetchurl
+        {
+          url = "https://github.com/zephyrproject-rtos/sdk-ng/releases/download/v${version}/zephyr-sdk-${version}-linux-x86_64-setup.run";
+          sha256 = "14bbzq4as4kgk5s3z41pvdz6221agwkh76q21npzfvvkkz96lb38";
+        }
+    else if stdenv.hostPlatform.system == "aarch64-linux" then
+      fetchurl
+        {
+          url = "https://github.com/zephyrproject-rtos/sdk-ng/releases/download/v${version}/zephyr-sdk-${version}-linux-aarch64-setup.run";
+          sha256 = "1s0y5njccm3xsm3baah6mgglywxwg37zjrfcbr3zzycsxhn901qc";
+        }
+    else
+      throw "Unsupported system: ${stdenv.hostPlatform.system}";
+
+  dontUnpack = true;
+
+  installPhase = ''
+    # Extract outer self-extracting archive
+    cp $src $TEMP/installer.run
+    chmod +x $TEMP/installer.run
+    $TEMP/installer.run --noexec --target $TEMP/outer
+
+    # Run the setup tool
+    cd $TEMP/outer
+    bash ./setup.sh -d $out -y -norc -nocmake
+  '';
+
+  meta = with lib; {
+    homepage = "https://www.zephyrproject.org/";
+    description = "Collection of compilers and tools for the Zephyr RTOS";
+    license = licenses.asl20;
+    platforms = [ "x86_64-linux" "aarch64-linux" ];
+    maintainers = with maintainers; [ artemist ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e322993db783..b16f9436a096 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12940,6 +12940,8 @@ with pkgs;
 
   z88dk = callPackage ../development/compilers/z88dk { };
 
+  zephyr-sdk = callPackage ../development/embedded/zephyr-sdk { };
+
   zulip = callPackage ../applications/networking/instant-messengers/zulip {
     # Bubblewrap breaks zulip, see https://github.com/NixOS/nixpkgs/pull/97264#issuecomment-704454645
     appimageTools = pkgs.appimageTools.override {
