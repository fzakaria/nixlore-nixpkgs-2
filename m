From: "Ethin Probst" <harlydavidsen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zecwallet: init at 1.8.3
Date: Tue, 06 Sep 2022 19:07:49 +0000
Message-ID: <190039.patch.454a4cb1de0e@nixpkgs.nixlore.dev>
In-Reply-To: <190039@nixpkgs.nixlore.dev>
References: <190039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190039/commits/454a4cb1de0e59994b67dc78cdf9f5f78c61e039
X-GitHub-Login: ethindp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../blockchains/zecwallet/default.nix         | 30 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/applications/blockchains/zecwallet/default.nix

diff --git a/pkgs/applications/blockchains/zecwallet/default.nix b/pkgs/applications/blockchains/zecwallet/default.nix
new file mode 100644
index 000000000000..3d657cd63351
--- /dev/null
+++ b/pkgs/applications/blockchains/zecwallet/default.nix
@@ -0,0 +1,30 @@
+{ lib, fetchurl, appimageTools }:
+
+appimageTools.wrapType2 rec {
+  pname = "zecwallet";
+  version = "1.8.3";
+
+  src = fetchurl {
+    url = "https://github.com/ZcashFoundation/zecwallet/releases/download/v${version}/Zecwallet.Fullnode-${version}.AppImage";
+    hash = "sha256-yUhtEbDryN304wKjFVoXKima+10InBjJstQgk8xLiz8=";
+  };
+
+  extraInstallCommands =
+    let contents = appimageTools.extract { inherit pname version src; };
+    in ''
+      mv $out/bin/${pname}-${version} $out/bin/${pname}
+
+      install -m 444 -D ${contents}/${pname}.desktop -t $out/share/applications
+      substituteInPlace $out/share/applications/${pname}.desktop \
+        --replace 'Exec=AppRun' 'Exec=${pname}'
+      cp -r ${contents}/usr/share/icons $out/share
+    '';
+
+  meta = with lib; {
+    description = "A fully featured shielded wallet for Zcash with embedded zcash node";
+    homepage = "https://www.zecwallet.co/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ethindp ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5d2f6ac66b91..95125910017b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32600,6 +32600,8 @@ with pkgs;
 
   zecwallet-lite = callPackage ../applications/blockchains/zecwallet-lite { };
 
+  zecwallet = callPackage ../applications/blockchains/zecwallet { };
+
   lightwalletd = callPackage ../applications/blockchains/lightwalletd { };
 
   openethereum = callPackage ../applications/blockchains/openethereum { };
