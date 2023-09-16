From: "Vikram Narayanan" <vikram186@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] keylime: init at v7.5.0
Date: Sat, 16 Sep 2023 21:38:10 +0000
Message-ID: <255540.patch.d859d4cfbb64@nixpkgs.nixlore.dev>
In-Reply-To: <255540@nixpkgs.nixlore.dev>
References: <255540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255540/commits/d859d4cfbb64765bc384effaedeb5af1c740c051
X-GitHub-Login: arkivm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/keylime/default.nix | 79 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  4 ++
 2 files changed, 83 insertions(+)
 create mode 100644 pkgs/tools/security/keylime/default.nix

diff --git a/pkgs/tools/security/keylime/default.nix b/pkgs/tools/security/keylime/default.nix
new file mode 100644
index 000000000000..4e4f1d6982fb
--- /dev/null
+++ b/pkgs/tools/security/keylime/default.nix
@@ -0,0 +1,79 @@
+{ lib
+, python3Packages
+, fetchFromGitHub
+, tpm2-tools
+, python3
+, pkg-config
+, swig
+, efivar
+, libssl
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "keylime";
+  version = "7.5.0";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "keylime";
+    repo = pname;
+    rev = "refs/tags/v${version}";
+    sha256 = "sha256-1lzLlyoNtIg21ximAr9f0Nj5MOIgXbnqLlAe3BUUKs8=";
+  };
+
+  buildInputs = [ efivar libssl ];
+
+  propagatedBuildInputs = [
+    tpm2-tools
+  ] ++ (with python3.pkgs; [
+    cryptography
+    tornado
+    pyzmq
+    pyyaml
+    requests
+    sqlalchemy
+    alembic
+    packaging
+    psutil
+    lark
+    pyasn1
+    pyasn1-modules
+    jinja2
+    gpgme
+    jsonschema
+    typing-extensions
+  ]);
+
+  postInstall = ''
+    install -D keylime.conf $out/etc/keylime.conf
+    install -D config/verifier.conf $out/etc/config/verifier.conf
+    install -D config/tenant.conf $out/etc/config/tenant.conf
+    install -D config/registrar.conf $out/etc/config/registrar.conf
+    install -D config/ca.conf $out/etc/config/ca.conf
+    install -D config/logging.conf $out/etc/config/logging.conf
+
+    # for enabling tests
+    substituteInPlace $out/lib/${python3.libPrefix}/site-packages/keylime/config.py --replace "libefivar.so.1" "${efivar.out}/lib/libefivar.so.1"
+  '';
+
+  # TODO: Enable tests
+  doCheck = false;
+
+  # TODO: tests are still broken
+  preCheck = ''
+    export KEYLIME_CONFIG=$out/etc/keylime.conf
+  '';
+
+  checkInputs = [
+    tpm2-tools
+    efivar
+  ];
+
+  meta = with lib; {
+    description = "A CNCF Project to Bootstrap & Maintain Trust on the Edge/Cloud and IoT";
+    homepage = "https://keylime.dev";
+    license = with licenses; [ asl20 ];
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ arkivm ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9193fc993d8d..057f89b8ba0d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2660,6 +2660,10 @@ with pkgs;
 
   image-analyzer = callPackage ../applications/emulators/cdemu/analyzer.nix { };
 
+  keylime = callPackage ../tools/security/keylime {
+    libssl = openssl;
+  };
+
   kega-fusion = pkgsi686Linux.callPackage ../applications/emulators/kega-fusion { };
 
   lambda-delta = callPackage ../applications/emulators/lambda-delta { };
