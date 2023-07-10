From: "Soner Sayakci" <s.sayakci@shopware.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mailpit: init at 1.7.0
Date: Mon, 10 Jul 2023 21:27:54 +0000
Message-ID: <242719.patch.7c4122087ac4@nixpkgs.nixlore.dev>
In-Reply-To: <242719@nixpkgs.nixlore.dev>
References: <242719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242719/commits/7c4122087ac4683d2bab585cfddc398ce8fb08ca
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mail/mailpit/default.nix | 51 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/servers/mail/mailpit/default.nix

diff --git a/pkgs/servers/mail/mailpit/default.nix b/pkgs/servers/mail/mailpit/default.nix
new file mode 100644
index 000000000000..184f412cc484
--- /dev/null
+++ b/pkgs/servers/mail/mailpit/default.nix
@@ -0,0 +1,51 @@
+{ lib
+, fetchurl
+, stdenvNoCC
+}:
+
+let
+  inherit (stdenvNoCC.hostPlatform) system;
+  throwSystem = throw "Unsupported system: ${system}";
+
+  plat = {
+    x86_64-linux = "linux-amd64";
+    x86_64-darwin = "darwin-amd64";
+    aarch64-linux = "linux-arm64";
+    aarch64-darwin = "darwin-arm64";
+  }.${system} or throwSystem;
+
+  hash = {
+    x86_64-linux = "sha256-ChrkpYWCF7zQN2ER0oeArzOSrM2ntt5btuAfyPTxGZE=";
+    x86_64-darwin = "sha256-3L68SXFcc92QjNfkXWsk7eElXCdg0XNe42Dx4WFq6vY=";
+    aarch64-linux = "sha256-BUryu2njZ4ZPCqKInrQDsQHGNRLFRidLy/Qc3LHLJ0c=";
+    aarch64-darwin = "sha256-YyMR2lbCXTspw9TBimTfRpfEKMvYrTl4LrLtn8hEbpw=";
+  }.${system} or throwSystem;
+in stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "mailpit";
+  version = "1.7.0";
+
+  setSourceRoot = "sourceRoot=`pwd`";
+
+  src = fetchurl {
+    url = "https://github.com/axllent/mailpit/releases/download/v${finalAttrs.version}/mailpit-${plat}.tar.gz";
+    inherit hash;
+  };
+
+  postInstall = ''
+    mkdir -p $out/bin
+    cp mailpit $out/bin
+  '';
+
+  meta = with lib; {
+    description = "An email and SMTP testing tool with API for developers";
+    homepage = "https://github.com/axllent/mailpit";
+    sourceProvenance = with lib.sourceTypes; [
+      binaryBytecode
+      binaryNativeCode
+    ];
+    changelog = "https://github.com/axllent/mailpit/releases/tag/v${version}";
+    maintainers = with maintainers; [ shyim ];
+    license = licenses.mit;
+    platforms = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0cbaa8c67d44..244cde012e9b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10201,6 +10201,8 @@ with pkgs;
 
   mailhog = callPackage ../servers/mail/mailhog { };
 
+  mailpit = callPackage ../servers/mail/mailpit { };
+
   mailnag = callPackage ../applications/networking/mailreaders/mailnag {
     availablePlugins = {
       # More are listed here: https://github.com/pulb/mailnag/#desktop-integration
