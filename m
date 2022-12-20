From: "Shamrock Lee" <44064051+ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] xrootd.passthru.test-xrdcp: init
Date: Tue, 20 Dec 2022 06:41:38 +0000
Message-ID: <206969.patch.4f424907226c@nixpkgs.nixlore.dev>
In-Reply-To: <206969@nixpkgs.nixlore.dev>
References: <206969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206969/commits/4f424907226c783b9203c5cddcd0a5276980dc79
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/xrootd/default.nix    |  7 ++++++-
 pkgs/tools/networking/xrootd/test-xrdcp.nix | 19 +++++++++++++++++++
 2 files changed, 25 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/tools/networking/xrootd/test-xrdcp.nix

diff --git a/pkgs/tools/networking/xrootd/default.nix b/pkgs/tools/networking/xrootd/default.nix
index 0f32ae4ab714..b6fa0bab28d3 100644
--- a/pkgs/tools/networking/xrootd/default.nix
+++ b/pkgs/tools/networking/xrootd/default.nix
@@ -36,7 +36,12 @@ stdenv.mkDerivation rec {
 
   outputs = [ "bin" "out" "dev" "man" ];
 
-  passthru.tests = lib.optionalAttrs enableTests && stdenv.isLinux {
+  passthru.tests = lib.optionalAttrs enableTests {
+    test-xrdcp = callPackage ./test-xrdcp.nix {
+      url = "root://eospublic.cern.ch//eos/opendata/alice/2010/LHC10h/000138275/ESD/0000/AliESDs.root";
+      hash = "sha256-tIcs2oi+8u/Qr+P7AAaPTbQT+DEt26gEdc4VNerlEHY=";
+    };
+  } // lib.optionalAttrs stdenv.isLinux {
     test-runner = callPackage ./test-runner.nix { };
   };
 
diff --git a/pkgs/tools/networking/xrootd/test-xrdcp.nix b/pkgs/tools/networking/xrootd/test-xrdcp.nix
new file mode 100644
index 000000000000..3b29e195813a
--- /dev/null
+++ b/pkgs/tools/networking/xrootd/test-xrdcp.nix
@@ -0,0 +1,19 @@
+{ lib
+, runCommandLocal
+, buildPlatform
+, xrootd
+, url
+, hash
+}: runCommandLocal (baseNameOf url)
+{
+  nativeBuildInputs = [ xrootd ];
+  outputHashAlgo = null;
+  outputHashMode = "flat";
+  outputHash = hash;
+  inherit url;
+}
+# Set [DY]LD_LIBRARY_PATH to workaround #169677
+# TODO: Remove the library path after #200830 get merged
+''
+  ${lib.optionalString buildPlatform.isDarwin "DY"}LD_LIBRARY_PATH=${lib.makeLibraryPath [ xrootd ]} xrdcp --force "$url" "$out"
+''
