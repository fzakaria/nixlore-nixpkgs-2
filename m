From: "Julien Malka" <julien@malka.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/24] baserow: added front
Date: Fri, 09 Jun 2023 16:32:40 +0000
Message-ID: <236877.patch.df3fbeae4280@nixpkgs.nixlore.dev>
In-Reply-To: <236877@nixpkgs.nixlore.dev>
References: <236877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236877/commits/df3fbeae4280161fdf2efbbe4a200268efed1753
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/baserow/frontend.nix | 67 +++++++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/servers/baserow/frontend.nix

diff --git a/pkgs/servers/baserow/frontend.nix b/pkgs/servers/baserow/frontend.nix
new file mode 100644
index 000000000000..14426fd15f19
--- /dev/null
+++ b/pkgs/servers/baserow/frontend.nix
@@ -0,0 +1,67 @@
+{ pkgs
+, lib
+, stdenv
+, fetchFromGitLab
+, makeWrapper
+, python3
+, fetchYarnDeps
+, fixup_yarn_lock
+, pkg-config
+, libsass
+, nodejs-16_x
+}:
+
+let
+  yarn_env = (pkgs.yarn.override { nodejs = nodejs-16_x; });
+  node = nodejs-16_x;
+in
+stdenv.mkDerivation rec {
+  pname = "baserow-front";
+  version = "1.14.0";
+  src = fetchFromGitLab {
+    owner = "bramw";
+    repo = "baserow";
+    rev = "refs/tags/${version}";
+    hash = "sha256-zT2afl3QNE2dO3JXjsZXqSmm1lv3EorG3mYZLQQMQ2Q=";
+  };
+
+  nativeBuildInputs = [ python3 yarn_env fixup_yarn_lock nodejs-16_x pkg-config libsass ];
+
+  offlineCache = fetchYarnDeps {
+    yarnLock = src + "/web-frontend/yarn.lock";
+    sha256 = "sha256-4WGU9GxBL82XmfaeRZtzwrRcTvL7yFfgpQ+enwq3xm8=";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+    export HOME=$PWD
+    export NODE_OPTIONS=--openssl-legacy-provider
+    cd web-frontend
+    fixup_yarn_lock yarn.lock
+    yarn config --offline set yarn-offline-mirror $offlineCache
+    yarn install --offline --frozen-lockfile --ignore-scripts
+    patchShebangs node_modules
+
+    mkdir -p $HOME/.node-gyp/${node.version}
+    echo 9 > $HOME/.node-gyp/${node.version}/installVersion
+
+    ln -sfv ${node}/include $HOME/.node-gyp/${node.version}
+    export npm_config_nodedir=${node}
+
+    pushd node_modules/node-sass
+    LIBSASS_EXT=auto yarn run build --offline
+    popd
+
+    NUXT_TELEMETRY_DISABLED=1 yarn build-local
+    cd ../
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    mkdir -p $out
+    cp -r . $out
+  '';
+
+  distPhase = "true";
+
+}
