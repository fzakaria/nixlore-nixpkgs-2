From: "Fabrizio Balliano" <fabrizio.balliano@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] Added magerun2
Date: Mon, 23 Jan 2023 11:25:25 +0000
Message-ID: <212249.patch.dfa6b2a55121@nixpkgs.nixlore.dev>
In-Reply-To: <212249@nixpkgs.nixlore.dev>
References: <212249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212249/commits/dfa6b2a551215a06d829f66496ac5cef3f50d99a
X-GitHub-Login: fballiano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../php-packages/n98-magerun2/default.nix     | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/development/php-packages/n98-magerun2/default.nix

diff --git a/pkgs/development/php-packages/n98-magerun2/default.nix b/pkgs/development/php-packages/n98-magerun2/default.nix
new file mode 100644
index 000000000000..0b795c3e6b36
--- /dev/null
+++ b/pkgs/development/php-packages/n98-magerun2/default.nix
@@ -0,0 +1,36 @@
+{ mkDerivation, fetchurl, makeWrapper, unzip, lib, php }:
+
+let
+  pname = "n98-magerun2";
+  version = "6.1.1";
+in
+mkDerivation {
+  inherit pname version;
+
+  src = fetchurl {
+    url = "https://files.magerun.net/n98-magerun2-${version}.phar";
+    sha256 = "bf3b68aa35c3b46d0c618b695021e454250956e5e9a467f5da01abf027172245";
+  };
+
+  dontUnpack = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    install -D $src $out/libexec/n98-magerun2/n98-magerun2-${version}.phar
+    makeWrapper ${php}/bin/php $out/bin/n98-magerun2 \
+      --add-flags "$out/libexec/n98-magerun2/n98-magerun2-${version}.phar" \
+      --prefix PATH : ${lib.makeBinPath [ unzip ]}
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "The swiss army knife for Magento 2 developers";
+    license = licenses.mit;
+    homepage = "https://magerun.net/";
+    changelog = "https://magerun.net/category/magerun/";
+    maintainers = with maintainers; [ offline ] ++ teams.php.members;
+  };
+}
