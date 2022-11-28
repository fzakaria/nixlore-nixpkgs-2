From: "Neal Wang" <nealwang.sh@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bun-baseline: init at 0.7.0
Date: Mon, 28 Nov 2022 00:32:18 +0000
Message-ID: <203379.patch.3975fb8a5d80@nixpkgs.nixlore.dev>
In-Reply-To: <203379@nixpkgs.nixlore.dev>
References: <203379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203379/commits/3975fb8a5d80e486aad7f030b9937eb56531a698
X-GitHub-Login: neowsl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 ++
 pkgs/development/web/bun-baseline/default.nix | 72 +++++++++++++++++++
 2 files changed, 78 insertions(+)
 create mode 100644 pkgs/development/web/bun-baseline/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 0fd3bf287ec8..1014b4a8d210 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10294,6 +10294,12 @@
     githubId = 24759037;
     name = "Mathias Sven";
   };
+  mathletedev = {
+    email = "nealwang.sh@protonmail.com";
+    github = "mathletedev";
+    githubId = 63214683;
+    name = "Neal Wang";
+  };
   mathnerd314 = {
     email = "mathnerd314.gph+hs@gmail.com";
     github = "Mathnerd314";
diff --git a/pkgs/development/web/bun-baseline/default.nix b/pkgs/development/web/bun-baseline/default.nix
new file mode 100644
index 000000000000..1f6d2793ca2c
--- /dev/null
+++ b/pkgs/development/web/bun-baseline/default.nix
@@ -0,0 +1,72 @@
+{ lib
+, stdenvNoCC
+, callPackage
+, fetchurl
+, autoPatchelfHook
+, unzip
+, openssl
+, writeShellScript
+, curl
+, jq
+, common-updater-scripts
+}:
+
+stdenvNoCC.mkDerivation rec {
+  version = "0.7.0";
+  pname = "bun";
+
+  src = passthru.sources.${stdenvNoCC.hostPlatform.system} or (throw "Unsupported system: ${stdenvNoCC.hostPlatform.system}");
+
+  strictDeps = true;
+  nativeBuildInputs = [ unzip ] ++ lib.optionals stdenvNoCC.isLinux [ autoPatchelfHook ];
+  buildInputs = [ openssl ];
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm 755 ./bun $out/bin/bun
+    runHook postInstall
+  '';
+  passthru = {
+    sources = {
+      "x86_64-darwin" = fetchurl {
+        url = "https://github.com/oven-sh/bun/releases/download/bun-v${version}/bun-darwin-x64-baseline.zip";
+        sha256 = "b2c33968b81ed0a3a0eb573668eaab2d3de268add91b47cbfc712b4ecf15b0ff";
+      };
+      "x86_64-linux" = fetchurl {
+        url = "https://github.com/oven-sh/bun/releases/download/bun-v${version}/bun-linux-x64-baseline.zip";
+        sha256 = "809b89b3e1c88343c0219f353d165a40a46a0b78802ccae6fbc51b4e01850ec7";
+      };
+    };
+    updateScript = writeShellScript "update-bun" ''
+      set -o errexit
+      export PATH="${lib.makeBinPath [ curl jq common-updater-scripts ]}"
+      NEW_VERSION=$(curl --silent https://api.github.com/repos/oven-sh/bun/releases/latest | jq '.tag_name | ltrimstr("bun-v")' --raw-output)
+      if [[ "${version}" = "$NEW_VERSION" ]]; then
+          echo "The new version same as the old version."
+          exit 0
+      fi
+      for platform in ${lib.escapeShellArgs meta.platforms}; do
+        update-source-version "bun" "0" "${lib.fakeSha256}" --source-key="sources.$platform"
+        update-source-version "bun" "$NEW_VERSION" --source-key="sources.$platform"
+      done
+    '';
+  };
+  meta = with lib; {
+    homepage = "https://bun.sh";
+    changelog = "https://github.com/Jarred-Sumner/bun/releases/tag/bun-v${version}";
+    description = "Incredibly fast JavaScript runtime, bundler, transpiler and package manager – all in one";
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    longDescription = ''
+      All in one fast & easy-to-use tool. Instead of 1,000 node_modules for development, you only need bun.
+    '';
+    license = with licenses; [
+      mit # bun core
+      lgpl21Only # javascriptcore and webkit
+    ];
+    maintainers = with maintainers; [ mathletedev ];
+    platforms = builtins.attrNames passthru.sources;
+  };
+}
