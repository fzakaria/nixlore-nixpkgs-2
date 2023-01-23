From: "Fabrizio Balliano" <fabrizio.balliano@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] Added n98-magerun
Date: Mon, 23 Jan 2023 11:25:24 +0000
Message-ID: <212249.patch.0c3d4309eb5b@nixpkgs.nixlore.dev>
In-Reply-To: <212249@nixpkgs.nixlore.dev>
References: <212249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212249/commits/0c3d4309eb5b688898550c0145f745316e07a643
X-GitHub-Login: fballiano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../php-packages/n98-magerun/default.nix      | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/development/php-packages/n98-magerun/default.nix

diff --git a/pkgs/development/php-packages/n98-magerun/default.nix b/pkgs/development/php-packages/n98-magerun/default.nix
new file mode 100644
index 000000000000..88040eed2343
--- /dev/null
+++ b/pkgs/development/php-packages/n98-magerun/default.nix
@@ -0,0 +1,36 @@
+{ mkDerivation, fetchurl, makeWrapper, unzip, lib, php }:
+
+let
+  pname = "n98-magerun";
+  version = "2.3.0";
+in
+mkDerivation {
+  inherit pname version;
+
+  src = fetchurl {
+    url = "https://files.magerun.net/n98-magerun-2.3.0.phar";
+    sha256 = "b3e09dafccd4dd505a073c4e8789d78ea3def893cfc475a214e1154bff3aa8e4";
+  };
+
+  dontUnpack = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    install -D $src $out/libexec/n98-magerun/n98-magerun.phar
+    makeWrapper ${php}/bin/php $out/bin/n98-magerun \
+      --add-flags "$out/libexec/n98-magerun/n98-magerun.phar" \
+      --prefix PATH : ${lib.makeBinPath [ unzip ]}
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "The swiss army knife for Magento developers";
+    license = licenses.mit;
+    homepage = "https://magerun.net/";
+    changelog = "https://magerun.net/category/magerun/";
+    maintainers = with maintainers; [ offline ] ++ teams.php.members;
+  };
+}
