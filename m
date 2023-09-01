From: =?utf-8?q?Ga=C3=ABl_Reyrol?= <me@gaelreyrol.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpPackages.castor: init at 0.8.0
Date: Fri, 01 Sep 2023 13:16:23 +0000
Message-ID: <252778.patch.dcca536d149a@nixpkgs.nixlore.dev>
In-Reply-To: <252778@nixpkgs.nixlore.dev>
References: <252778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252778/commits/dcca536d149a47ae32f16647bef438f39480211a
X-GitHub-Login: gaelreyrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../php-packages/castor/default.nix           | 60 +++++++++++++++++++
 pkgs/top-level/php-packages.nix               |  2 +
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/development/php-packages/castor/default.nix

diff --git a/pkgs/development/php-packages/castor/default.nix b/pkgs/development/php-packages/castor/default.nix
new file mode 100644
index 0000000000000..ed6ce2ba33f45
--- /dev/null
+++ b/pkgs/development/php-packages/castor/default.nix
@@ -0,0 +1,60 @@
+{ lib
+, stdenv
+, fetchurl
+, makeBinaryWrapper
+, installShellFiles
+, php
+, nix-update-script
+, testers
+, castor
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "castor";
+  version = "0.8.0";
+
+
+  src = fetchurl {
+    url = "https://github.com/jolicode/castor/releases/download/v${finalAttrs.version}/castor.linux-amd64.phar";
+    hash = "sha256-0lnn4mS1/DgUoRoMFvCjwQ0j9CX9XWlskbtX9roFCfc=";
+  };
+
+  dontUnpack = true;
+
+  nativeBuildInputs = [ makeBinaryWrapper installShellFiles ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    install -D $src $out/libexec/castor/castor.phar
+    makeWrapper ${php}/bin/php $out/bin/castor \
+      --add-flags "$out/libexec/castor/castor.phar"
+    runHook postInstall
+  '';
+
+  # castor requires to be initialized to generate completion files
+  postInstall = ''
+    echo "yes" | ${php}/bin/php $src
+    installShellCompletion --cmd castor \
+      --bash <($out/bin/castor completion bash) \
+      --fish <($out/bin/castor completion fish) \
+      --zsh <($out/bin/castor completion zsh)
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion {
+      inherit (finalAttrs) version;
+      package = castor;
+      command = "castor --version";
+    };
+  };
+
+  meta = with lib; {
+    description = "DX oriented task runner and command launcher built with PHP";
+    homepage = "https://github.com/jolicode/castor";
+    changelog = "https://github.com/jolicode/castor/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ gaelreyrol ];
+  };
+})
diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index df8acbf2900f5..f60ae14cf585f 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -169,6 +169,8 @@ lib.makeScope pkgs.newScope (self: with self; {
   tools = {
     box = callPackage ../development/php-packages/box { };
 
+    castor = callPackage ../development/php-packages/castor { };
+
     composer = callPackage ../development/php-packages/composer { };
 
     deployer = callPackage ../development/php-packages/deployer { };
