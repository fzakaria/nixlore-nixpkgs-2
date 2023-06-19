From: "Mostly Void" <7rat13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] casdoor: init at 1.379.0
Date: Mon, 19 Jun 2023 19:33:06 +0000
Message-ID: <238638.patch.cbfa9ba92d06@nixpkgs.nixlore.dev>
In-Reply-To: <238638@nixpkgs.nixlore.dev>
References: <238638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238638/commits/cbfa9ba92d0634781d656ee07adfea05ef7194cc
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/casdoor/default.nix       | 79 ++++++++++++++++++++
 pkgs/servers/casdoor/fix-webroot.patch | 29 ++++++++
 pkgs/servers/casdoor/package.json      | 99 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 +
 4 files changed, 209 insertions(+)
 create mode 100644 pkgs/servers/casdoor/default.nix
 create mode 100644 pkgs/servers/casdoor/fix-webroot.patch
 create mode 100644 pkgs/servers/casdoor/package.json

diff --git a/pkgs/servers/casdoor/default.nix b/pkgs/servers/casdoor/default.nix
new file mode 100644
index 000000000000..53e5ec9d7e94
--- /dev/null
+++ b/pkgs/servers/casdoor/default.nix
@@ -0,0 +1,79 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, mkYarnPackage
+, fetchYarnDeps
+, makeWrapper
+, substituteAll
+}:
+
+let
+
+  pname = "casdoor";
+  version = "1.379.0";
+
+  fullSrc = fetchFromGitHub {
+    owner = "casdoor";
+    repo = "casdoor";
+    rev = "v${version}";
+    hash = "sha256-V+8i98n3tK0Ni5nuh0mRN2ojURIbbzVJCrdcBrB+QuQ=";
+  };
+
+  web-build = mkYarnPackage rec {
+    inherit version;
+    src = fullSrc + "/web";
+
+    pname = "casdoor-web";
+
+    offlineCache = fetchYarnDeps {
+      yarnLock = src + "/yarn.lock";
+      sha256 = "sha256-YVLsn5vX7Azg0QxQPpvknciHwzkp3CUDcifLfqoe860=";
+    };
+
+    packageJSON = ./package.json;
+
+    buildPhase = ''
+      runHook preBuild
+
+      export HOME=$(mktemp -d)
+
+      DISABLE_ESLINT_PLUGIN=true yarn --offline build
+
+      mkdir -p $out/share/web
+
+      cp -r deps/web/build $out/share/web
+
+      runHook postBuild
+    '';
+
+    distPhase = "true";
+    dontInstall = true;
+  };
+in
+buildGoModule {
+
+  inherit pname version;
+  src = fullSrc;
+
+  vendorHash = "sha256-1qHUUX3F0OOMQVHDwJTG1nvk5J0/KgJTh5YIYkONPBc=";
+
+  doCheck = false; # requires network access
+
+  ldflags = [ "-s" "-w" ];
+
+  patches = [
+    # The webroot is hardcoded as ./wwwroot
+    (substituteAll {
+      src = ./fix-webroot.patch;
+      web_root = "${web-build}/share/";
+    })
+  ];
+
+  meta = with lib; {
+    description =
+      "An open-source Identity and Access Management (IAM) / Single-Sign-On (SSO) platform";
+    homepage = "https://github.com/casdoor/casdoor";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ dit7ya ];
+  };
+}
diff --git a/pkgs/servers/casdoor/fix-webroot.patch b/pkgs/servers/casdoor/fix-webroot.patch
new file mode 100644
index 000000000000..35188087b087
--- /dev/null
+++ b/pkgs/servers/casdoor/fix-webroot.patch
@@ -0,0 +1,29 @@
+diff --git a/routers/static_filter.go b/routers/static_filter.go
+index b8ecc9f..730f04d 100644
+--- a/routers/static_filter.go
++++ b/routers/static_filter.go
+@@ -48,21 +48,21 @@ func StaticFilter(ctx *context.Context) {
+ 		return
+ 	}
+ 
+-	path := "web/build"
++	path := "@web_root@" + "web/build"
+ 	if urlPath == "/" {
+ 		path += "/index.html"
+ 	} else {
+ 		path += urlPath
+ 	}
+ 
+-	path2 := strings.TrimPrefix(path, "web/build/images/")
++	path2 := strings.TrimLeft(path, "@web_root@" + "web/build/images/")
+ 	if util.FileExist(path2) {
+ 		makeGzipResponse(ctx.ResponseWriter, ctx.Request, path2)
+ 		return
+ 	}
+ 
+ 	if !util.FileExist(path) {
+-		path = "web/build/index.html"
++		path = "@web_root@" + "web/build/index.html"
+ 	}
+ 	if !util.FileExist(path) {
+ 		return
diff --git a/pkgs/servers/casdoor/package.json b/pkgs/servers/casdoor/package.json
new file mode 100644
index 000000000000..9f29d2f785f9
--- /dev/null
+++ b/pkgs/servers/casdoor/package.json
@@ -0,0 +1,99 @@
+{
+  "name": "web",
+  "version": "0.1.0",
+  "private": true,
+  "dependencies": {
+    "@ant-design/cssinjs": "^1.8.1",
+    "@ant-design/icons": "^4.7.0",
+    "@craco/craco": "^6.4.5",
+    "@crowdin/cli": "^3.7.10",
+    "@ctrl/tinycolor": "^3.5.0",
+    "@emotion/react": "^11.10.5",
+    "@metamask/eth-sig-util": "^6.0.0",
+    "@testing-library/jest-dom": "^4.2.4",
+    "@testing-library/react": "^9.3.2",
+    "@testing-library/user-event": "^7.1.2",
+    "antd": "5.2.3",
+    "antd-token-previewer": "^1.1.0-22",
+    "buffer": "^6.0.3",
+    "codemirror": "^5.61.1",
+    "copy-to-clipboard": "^3.3.1",
+    "core-js": "^3.25.0",
+    "craco-less": "^2.0.0",
+    "eslint-plugin-unused-imports": "^2.0.0",
+    "file-saver": "^2.0.5",
+    "i18n-iso-countries": "^7.0.0",
+    "i18next": "^19.8.9",
+    "libphonenumber-js": "^1.10.19",
+    "moment": "^2.29.1",
+    "react": "^18.2.0",
+    "react-app-polyfill": "^3.0.0",
+    "react-codemirror2": "^7.2.1",
+    "react-cropper": "^2.1.7",
+    "react-device-detect": "^2.2.2",
+    "react-dom": "^18.2.0",
+    "react-github-corner": "^2.5.0",
+    "react-google-one-tap-login": "^0.1.1",
+    "react-helmet": "^6.1.0",
+    "react-highlight-words": "^0.18.0",
+    "react-i18next": "^11.8.7",
+    "react-metamask-avatar": "^1.2.1",
+    "react-router-dom": "^5.3.3",
+    "react-scripts": "5.0.1",
+    "react-social-login-buttons": "^3.4.0"
+  },
+  "scripts": {
+    "start": "cross-env PORT=7001 craco start",
+    "build": "craco build",
+    "test": "craco test",
+    "eject": "craco eject",
+    "crowdin:sync": "crowdin upload && crowdin download",
+    "preinstall": "node -e \"if (process.env.npm_execpath.indexOf('yarn') === -1) throw new Error('Use yarn for installing: https://yarnpkg.com/en/docs/install')\"",
+    "fix": "eslint --fix src/**/*.{js,jsx,ts,tsx}",
+    "lint:css": "stylelint src/**/*.{css,less} --fix"
+  },
+  "eslintConfig": {
+    "extends": "react-app"
+  },
+  "browserslist": {
+    "production": [
+      ">0.2%",
+      "not dead",
+      "not op_mini all",
+      "ie > 8"
+    ],
+    "development": [
+      "last 1 chrome version",
+      "last 1 firefox version",
+      "last 1 safari version",
+      "ie > 8"
+    ]
+  },
+  "devDependencies": {
+    "@babel/core": "^7.18.13",
+    "@babel/eslint-parser": "^7.18.9",
+    "@babel/preset-react": "^7.18.6",
+    "cross-env": "^7.0.3",
+    "cypress": "^12.5.1",
+    "eslint": "8.22.0",
+    "eslint-plugin-react": "^7.31.1",
+    "husky": "^4.3.8",
+    "lint-staged": "^13.0.3",
+    "stylelint": "^14.11.0",
+    "stylelint-config-recommended-less": "^1.0.4",
+    "stylelint-config-standard": "^28.0.0"
+  },
+  "lint-staged": {
+    "src/**/*.{css,less}": [
+      "stylelint --fix"
+    ],
+    "src/**/*.{js,jsx,ts,tsx}": [
+      "eslint --fix"
+    ]
+  },
+  "husky": {
+    "hooks": {
+      "pre-commit": "lint-staged"
+    }
+  }
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bbd930189032..14a674ff9910 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -393,6 +393,8 @@ with pkgs;
 
   caroline = callPackage ../development/libraries/caroline { };
 
+  casdoor = callPackage ../servers/casdoor { };
+
   castget = callPackage ../applications/networking/feedreaders/castget { };
 
   castxml = callPackage ../development/tools/castxml { };
