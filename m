From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] misskey: init at 12.107.0
Date: Fri, 25 Feb 2022 15:58:06 +0000
Message-ID: <161855.patch.a71c055e18fd@nixpkgs.nixlore.dev>
In-Reply-To: <161855@nixpkgs.nixlore.dev>
References: <161855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161855/commits/a71c055e18fd29481618611ff9b62b175c6d06fa
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/misskey/default.nix | 95 ++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  2 +
 2 files changed, 97 insertions(+)
 create mode 100644 pkgs/servers/misskey/default.nix

diff --git a/pkgs/servers/misskey/default.nix b/pkgs/servers/misskey/default.nix
new file mode 100644
index 000000000000..3d6a89d7007a
--- /dev/null
+++ b/pkgs/servers/misskey/default.nix
@@ -0,0 +1,95 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, fetchYarnDeps
+, fixup_yarn_lock
+, yarn
+, nodejs
+, python3
+, pkg-config
+, glib
+, vips
+}:
+
+let
+  version = "12.107.0";
+
+  src = fetchFromGitHub {
+    owner = "misskey-dev";
+    repo = "misskey";
+    rev = version;
+    sha256 = "sha256-ovoqqFnWZe99yeYWKfiGR0BgyvOnWyb2wa026qKL8Io=";
+  };
+
+  deps = fetchYarnDeps {
+    yarnLock = "${src}/yarn.lock";
+    sha256 = "sha256-c8R5w0DffBtEkaePyPjJsb3OsNaN9lCDzf4QWSTfMPk=";
+  };
+  backendDeps = fetchYarnDeps {
+    yarnLock = "${src}/packages/backend/yarn.lock";
+    sha256 = "sha256-AJ9RB0fJTHELPoqshM9Tvaq/fXpwiiU55n4zvSvZRN4=";
+  };
+  clientDeps = fetchYarnDeps {
+    yarnLock = "${src}/packages/client/yarn.lock";
+    sha256 = "sha256-Jk3XCsrSUyRAaUC6tJBqBslmU2J26bJyw64TAovCLH8=";
+  };
+
+in stdenv.mkDerivation {
+  pname = "misskey";
+  inherit version src;
+
+  nativeBuildInputs = [ fixup_yarn_lock yarn nodejs python3 pkg-config ];
+  buildInputs = [ glib vips ];
+
+  buildPhase = ''
+    export HOME=$PWD
+    export NODE_ENV=production
+
+    # Build node modules
+    fixup_yarn_lock yarn.lock
+    fixup_yarn_lock packages/backend/yarn.lock
+    fixup_yarn_lock packages/client/yarn.lock
+    yarn config --offline set yarn-offline-mirror ${deps}
+    yarn install --offline --frozen-lockfile --ignore-engines --ignore-scripts --no-progress
+    (
+      cd packages/backend
+      yarn config --offline set yarn-offline-mirror ${backendDeps}
+      yarn install --offline --frozen-lockfile --ignore-engines --ignore-scripts --no-progress
+    )
+    (
+      cd packages/client
+      yarn config --offline set yarn-offline-mirror ${clientDeps}
+      yarn install --offline --frozen-lockfile --ignore-engines --ignore-scripts --no-progress
+    )
+    patchShebangs node_modules
+    patchShebangs packages/backend/node_modules
+    patchShebangs packages/client/node_modules
+    (
+      cd packages/backend/node_modules/re2
+      npm_config_nodedir=${nodejs} npm run rebuild
+    )
+    (
+      cd packages/backend/node_modules/sharp
+      npm_config_nodedir=${nodejs} ../.bin/node-gyp rebuild
+    )
+
+    yarn build
+  '';
+
+  installPhase = ''
+    mkdir -p $out/packages/client
+    ln -s /var/lib/misskey $out/files
+    ln -s /run/misskey $out/.config
+    cp -r locales node_modules built $out
+    cp -r packages/backend $out/packages/backend
+    cp -r packages/client/assets $out/packages/client/assets
+  '';
+
+  meta = with lib; {
+    description = "Interplanetary microblogging platform. 🚀";
+    homepage = "https://misskey-hub.net/";
+    license = licenses.agpl3;
+    maintainers = with maintainers; [ yuka kloenk ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 14b813124822..0de9ba0a2651 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21473,6 +21473,8 @@ with pkgs;
 
   miniHttpd = callPackage ../servers/http/mini-httpd {};
 
+  misskey = callPackage ../servers/misskey { };
+
   mlflow-server = callPackage ../servers/mlflow-server { };
 
   mlmmj = callPackage ../servers/mail/mlmmj { };
