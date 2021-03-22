From: "Phillip Cloud" <cloud@standard.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] one-password-cli: init at 1.8.0
Date: Mon, 22 Mar 2021 14:16:06 +0000
Message-ID: <117234.patch.f7febb54f35f@nixpkgs.nixlore.dev>
In-Reply-To: <117234@nixpkgs.nixlore.dev>
References: <117234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117234/commits/f7febb54f35f18f52945036b5759167d3fdacdfe
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../security/one-password-cli/default.nix     | 72 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 74 insertions(+)
 create mode 100644 pkgs/tools/security/one-password-cli/default.nix

diff --git a/pkgs/tools/security/one-password-cli/default.nix b/pkgs/tools/security/one-password-cli/default.nix
new file mode 100644
index 000000000000..11c774a88d00
--- /dev/null
+++ b/pkgs/tools/security/one-password-cli/default.nix
@@ -0,0 +1,72 @@
+{ lib
+, stdenv
+, autoPatchelfHook
+, fetchzip
+}:
+
+let
+  archNameMapping = {
+    i686 = "386";
+    x86_64 = "amd64";
+    aarch64 = "arm";
+    armv5tel = "arm";
+    armv6l = "arm";
+    armv7a = "arm";
+    armv7l = "arm";
+  };
+  archName = archNameMapping.${stdenv.targetPlatform.uname.processor};
+  kernelName = stdenv.targetPlatform.parsed.kernel.name;
+in
+
+stdenv.mkDerivation rec {
+  pname = "one-password";
+  version = "1.8.0";
+
+  nativeBuildInputs = [ autoPatchelfHook ];
+
+  src = fetchzip {
+    url = "https://cache.agilebits.com/dist/1P/op/pkg/v${version}/op_${kernelName}_${archName}_v${version}.zip";
+    sha256 = "1651ricswsdq9yi742k4403qar7cvfc2glr4wr2glga7f891spax";
+    postFetch = ''
+      mkdir $out
+      cd $out
+
+      unzip $downloadedFile
+      rm -rf op.sig
+    '';
+  };
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp $src/op $out/bin/op
+  '';
+
+  meta = with lib; {
+    description = "1Password command line tool";
+    homepage = "https://1password.com/downloads/command-line/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ cpcloud ];
+    platforms = [
+      "x86_64-darwin"
+
+      "i686-freebsd"
+      "x86_64-freebsd"
+
+      "i686-linux"
+      "x86_64-linux"
+
+      "aarch64-linux"
+      "armv5tel-linux"
+      "armv6l-linux"
+      "armv7a-linux"
+      "armv7l-linux"
+
+      "i686-openbsd"
+      "x86_64-openbsd"
+    ];
+    changelog = "https://app-updates.agilebits.com/product_history/CLI";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6990a193ff02..718781de167c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1456,6 +1456,8 @@ in
 
   browserpass = callPackage ../tools/security/browserpass { };
 
+  one-password-cli = callPackage ../tools/security/one-password-cli { };
+
   passff-host = callPackage ../tools/security/passff-host { };
 
   oracle-instantclient = callPackage ../development/libraries/oracle-instantclient { };
