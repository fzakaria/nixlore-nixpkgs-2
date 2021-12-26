From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] funkwhale: init at 1.2.1
Date: Sun, 26 Dec 2021 00:33:09 +0000
Message-ID: <152160.patch.829913b62f60@nixpkgs.nixlore.dev>
In-Reply-To: <152160@nixpkgs.nixlore.dev>
References: <152160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152160/commits/829913b62f60a7aa9b68e4e8e60cbf7794348931
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/funkwhale/default.nix  | 201 +++++++++++++++++++
 pkgs/servers/web-apps/funkwhale/package.json | 121 +++++++++++
 pkgs/servers/web-apps/funkwhale/pin.json     |   5 +
 pkgs/servers/web-apps/funkwhale/update       |  36 ++++
 pkgs/top-level/all-packages.nix              |   2 +
 5 files changed, 365 insertions(+)
 create mode 100644 pkgs/servers/web-apps/funkwhale/default.nix
 create mode 100644 pkgs/servers/web-apps/funkwhale/package.json
 create mode 100644 pkgs/servers/web-apps/funkwhale/pin.json
 create mode 100755 pkgs/servers/web-apps/funkwhale/update

diff --git a/pkgs/servers/web-apps/funkwhale/default.nix b/pkgs/servers/web-apps/funkwhale/default.nix
new file mode 100644
index 000000000000..b5cb764b6755
--- /dev/null
+++ b/pkgs/servers/web-apps/funkwhale/default.nix
@@ -0,0 +1,201 @@
+{ lib
+, callPackage
+, fetchFromGitLab
+, fetchFromGitHub
+, python3
+, mkYarnPackage
+, fetchYarnDeps
+, jq
+, ffmpeg
+}:
+
+let
+  pinData = lib.importJSON ./pin.json;
+
+  pname = "funkwhale";
+  version = pinData.version;
+
+  python = python3.override {
+    packageOverrides = self: super: {
+      aioredis = super.aioredis.overridePythonAttrs (oldAttrs: rec {
+        version = "1.3.1";
+        src = oldAttrs.src.override {
+          inherit version;
+          sha256 = "0fi7jd5hlx8cnv1m97kv9hc4ih4l8v15wzkqwsp73is4n0qazy0m";
+        };
+      });
+
+      # https://dev.funkwhale.audio/funkwhale/funkwhale/-/issues/1516
+      asgiref = super.asgiref.overridePythonAttrs (oldAttrs: rec {
+        version = "3.3.4";
+        src = fetchFromGitHub {
+          owner = "django";
+          repo = "asgiref";
+          rev = version;
+          sha256 = "1rr76252l6p12yxc0q4k9wigg1jz8nsqga9c0nixy9q77zhvh9n2";
+        };
+      });
+
+      django = super.django_3;
+
+      django-oauth-toolkit = super.django-oauth-toolkit.overridePythonAttrs (oldAttrs: rec {
+        version = "1.5.0";
+        src = fetchFromGitHub {
+          owner = "jazzband";
+          repo = "django-oauth-toolkit";
+          rev = version;
+          sha256 = "1il6g4vqxh9s8sh3b3vqw7l6y504nl15c0lbh0jin59ns9y61hg3";
+        };
+      });
+    };
+  };
+
+  src = fetchFromGitLab {
+    domain = "dev.funkwhale.audio";
+    owner = pname;
+    repo = pname;
+    rev = version;
+    sha256 = pinData.repoSha256;
+  };
+
+  frontend = mkYarnPackage {
+    pname = "funkwhale-frontend";
+    inherit version;
+    src = src + "/front";
+    packageJSON = ./package.json;
+
+    offlineCache = fetchYarnDeps {
+      name = "funkwhale-frontend-yarndeps-${version}";
+      yarnLock = src + "/front/yarn.lock";
+      sha256 = pinData.yarnOfflineCacheSha256;
+    };
+
+    postPatch = ''
+      # patch shebangs that patchshebangs can't handle
+      sed -i 's/env -S bash -eux/env bash\nset -eu/' scripts/*.sh
+
+      # get rid of yarns offline warnings
+      substituteInPlace scripts/utils.sh \
+        --replace "yarn bin" "yarn --offline bin"
+
+      # follow symlinks in find command
+      substituteInPlace scripts/fix-fomantic-css.sh \
+        --replace "find" "find -L"
+
+      patchShebangs scripts
+    '';
+
+    nativeBuildInputs = [
+      jq
+      python3
+    ];
+
+    buildPhase = ''
+      export HOME=$PWD/yarn_home
+      (
+        cd deps/front
+        rm node_modules
+        ln -s ../../node_modules node_modules
+      )
+      yarn --offline run fix-fomantic-css
+
+      # Error: No PostCSS Config found in: /build/front/node_modules/fomantic-ui-css/tweaked
+      echo "module.exports = {};" > node_modules/fomantic-ui-css/tweaked/postcss.config.js
+
+      yarn --offline build
+    '';
+
+    installPhase = ''
+      cp -rv deps/front/dist $out
+    '';
+
+    distPhase = "true";
+  };
+
+  path = lib.makeBinPath [
+    ffmpeg
+  ];
+in
+python.pkgs.buildPythonApplication rec {
+  inherit pname version src;
+  format = "other";
+
+  dontBuild = true;
+
+  propagatedBuildInputs = with python.pkgs; [
+    PyLD
+    aiohttp
+    arrow
+    asgiref
+    bleach
+    boto3
+    celery
+    cffi
+    channels
+    channels-redis
+    click
+    cryptography
+    django-allauth
+    django-auth-ldap
+    django-cacheops
+    django-cleanup
+    django-cors-headers
+    django-dynamic-preferences
+    django-environ
+    django-filter
+    django-oauth-toolkit
+    django-redis
+    django-rest-auth
+    django-storages
+    django-versatileimagefield
+    django
+    djangorestframework
+    feedparser
+    kombu
+    ldap
+    markdown
+    musicbrainzngs
+    mutagen
+    persisting-theory
+    pillow
+    psycopg2
+    pydub
+    pymemoize
+    pyopenssl
+    magic
+    pytz
+    redis
+    requests
+    requests-http-signature
+    service-identity
+    unicode-slugify
+    uvicorn
+    watchdog
+  ];
+
+  installPhase = ''
+    mkdir -p $out/lib
+    cp -r $src/api $out/lib/funkwhale
+
+    chmod +x $out/lib/funkwhale/manage.py
+    makeWrapper $out/lib/funkwhale/manage.py $out/bin/funkwhale \
+      --prefix PYTHONPATH : "$PYTHONPATH" \
+      --prefix PATH : "${path}"
+  '';
+
+  # tests require postgresl, due to usage of pg_extensions
+  doCheck = false;
+
+  passthru = {
+    inherit frontend path python;
+    pythonPath = python.pkgs.makePythonPath propagatedBuildInputs;
+    updateScript = ./update.sh;
+  };
+
+  meta = with lib; {
+    description = "A social platform to enjoy and share music";
+    homepage = "https://funkwhale.audio";
+    license = licenses.agpl3Plus;
+    maintainers = with maintainers; [ hexa ];
+  };
+}
diff --git a/pkgs/servers/web-apps/funkwhale/package.json b/pkgs/servers/web-apps/funkwhale/package.json
new file mode 100644
index 000000000000..8fa78a2f9dd8
--- /dev/null
+++ b/pkgs/servers/web-apps/funkwhale/package.json
@@ -0,0 +1,121 @@
+{
+  "name": "front",
+  "version": "0.1.0",
+  "private": true,
+  "description": "Funkwhale front-end",
+  "author": "Funkwhale Collective <contact@funkwhale.audio>",
+  "scripts": {
+    "serve": "[ ! -d src/translations ] && npm run i18n-compile; vue-cli-service serve --port ${VUE_PORT:-8080} --host ${VUE_HOST:-0.0.0.0}",
+    "build": "scripts/i18n-compile.sh && vue-cli-service build",
+    "test:unit": "vue-cli-service test:unit --reporter mocha-junit-reporter",
+    "lint": "eslint --ext .js,.vue src",
+    "i18n-compile": "scripts/i18n-compile.sh",
+    "i18n-extract": "scripts/i18n-extract.sh",
+    "fix-fomantic-css": "scripts/fix-fomantic-css.sh",
+    "postinstall": "yarn run fix-fomantic-css"
+  },
+  "dependencies": {
+    "axios": "^0.21.1",
+    "axios-auth-refresh": "^2.2.6",
+    "core-js": "^3.6.4",
+    "diff": "^4.0.1",
+    "django-channels": "1.1.6",
+    "focus-trap": "^5.1.0",
+    "fomantic-ui-css": "^2.8.3",
+    "howler": "^2.2.1",
+    "js-logger": "^1.4.1",
+    "lodash": "^4.17.21",
+    "moment": "^2.22.2",
+    "qs": "^6.7.0",
+    "register-service-worker": "^1.6.2",
+    "sanitize-html": "^2.3.3",
+    "sass": "^1.26.5",
+    "showdown": "^1.8.6",
+    "text-clipper": "^1.3.0",
+    "vue": "^2.6.10",
+    "vue-gettext": "^2.1.0",
+    "vue-lazyload": "^1.2.6",
+    "vue-plyr": "^5.0.4",
+    "vue-router": "^3.0.1",
+    "vue-upload-component": "^2.8.11",
+    "vuedraggable": "^2.16.0",
+    "vuex": "^3.0.1",
+    "vuex-persistedstate": "^2.5.4",
+    "vuex-router-sync": "^5.0.0"
+  },
+  "devDependencies": {
+    "@babel/eslint-parser": "^7.13.14",
+    "@vue/cli-plugin-babel": "~4.2.2",
+    "@vue/cli-plugin-pwa": "~4.2.2",
+    "@vue/cli-plugin-unit-mocha": "~4.2.2",
+    "@vue/cli-service": "~4.2.2",
+    "@vue/test-utils": "^1.0.0-beta.20",
+    "chai": "^4.1.2",
+    "easygettext": "^2.6.3",
+    "eslint": "^7.25.0",
+    "eslint-config-standard": "^16.0.2",
+    "eslint-plugin-html": "^4.0.5",
+    "eslint-plugin-import": "^2.22.1",
+    "eslint-plugin-node": "^11.1.0",
+    "eslint-plugin-promise": "^4.3.1",
+    "eslint-plugin-vue": "^7.9.0",
+    "glob-all": "^3.1.0",
+    "mocha": "^5.2.0",
+    "mocha-junit-reporter": "^2.0.0",
+    "moxios": "^0.4.0",
+    "preload-webpack-plugin": "^3.0.0-beta.4",
+    "purgecss-webpack-plugin": "^1.6.0",
+    "sass-loader": "^8.0.2",
+    "sinon": "^6.1.5",
+    "vue-template-compiler": "^2.5.17",
+    "webpack-bundle-size-analyzer": "^3.0.0"
+  },
+  "eslintConfig": {
+    "root": true,
+    "env": {
+      "browser": true,
+      "node": true
+    },
+    "plugins": [
+      "html"
+    ],
+    "rules": {
+      "no-console": 0,
+      "no-unused-vars": [
+        2,
+        {
+          "vars": "all",
+          "args": "none"
+        }
+      ]
+    },
+    "extends": [
+      "plugin:vue/essential",
+      "eslint:recommended"
+    ],
+    "parserOptions": {
+      "parser": "babel-eslint"
+    }
+  },
+  "postcss": {
+    "plugins": {
+      "autoprefixer": {}
+    }
+  },
+  "browserslist": [
+    "IE >= 11",
+    "Firefox >= 52",
+    "ChromeAndroid >= 70",
+    "Chrome >= 49",
+    "Safari >= 9",
+    "Edge >= 16",
+    "Opera >= 57",
+    "OperaMini >= 57",
+    "Samsung >= 7",
+    "FirefoxAndroid >= 63",
+    "UCAndroid >= 11",
+    "iOS >= 9",
+    "Android >= 4",
+    "not dead"
+  ]
+}
diff --git a/pkgs/servers/web-apps/funkwhale/pin.json b/pkgs/servers/web-apps/funkwhale/pin.json
new file mode 100644
index 000000000000..7481c1c0a3bf
--- /dev/null
+++ b/pkgs/servers/web-apps/funkwhale/pin.json
@@ -0,0 +1,5 @@
+{
+  "version": "1.2.1",
+  "repoSha256": "09h58y13a1kxv8ghprzvq5bszkxwh7dp95afvy3cv2xibb2z87vd",
+  "yarnOfflineCacheSha256": "0p5cnryvw3cjazldf08j52nrkabb0rfcq8zh2vffyhrs8py7q1kg"
+}
diff --git a/pkgs/servers/web-apps/funkwhale/update b/pkgs/servers/web-apps/funkwhale/update
new file mode 100755
index 000000000000..0f568ab80dad
--- /dev/null
+++ b/pkgs/servers/web-apps/funkwhale/update
@@ -0,0 +1,36 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i oil -p jq sd nix-prefetch-git moreutils oil nixUnstable prefetch-yarn-deps
+
+# TODO set to `verbose` or `extdebug` once implemented in oil
+shopt --set verbose
+
+const directory = $(dirname $0 | xargs realpath)
+const domain = "dev.funkwhale.audio"
+const owner = "funkwhale"
+const repo = "funkwhale"
+const latest_rev = $(curl -q https://${domain}/api/v4/projects/${owner}%2F${repo}/repository/tags | \
+  jq -r 'first.name')
+const latest_version = $(echo $latest_rev)
+const current_version = $(jq -r '.version' $directory/pin.json)
+if ($latest_version === $current_version) {
+  echo "funkwhale is already up-to-date"
+  return 0
+} else {
+  const source = "https://$domain/$owner/$repo/-/raw/$latest_version"
+  const package_json = $(curl -qf $source/front/package.json)
+  echo $package_json > $directory/package.json
+
+  const repo_meta = $(nix-prefetch-git https://${domain}/${owner}/${repo}.git --rev $latest_rev)
+  const repo_hash = $(echo $repo_meta | jq -r '.sha256')
+
+  const yarn_lock = $(curl -qf $source/front/yarn.lock)
+  echo $yarn_lock > /tmp/funkwhale-yarn.lock
+  const yarn_offline_cache_hash = $(prefetch-yarn-deps /tmp/funkwhale-yarn.lock)
+  rm /tmp/funkwhale-yarn.lock
+
+  jq ".version = \"$latest_version\" | \
+      .\"repoSha256\" = \"$repo_hash\" | \
+      .\"yarnOfflineCacheSha256\" = \"$yarn_offline_cache_hash\"" $directory/pin.json | sponge $directory/pin.json
+
+  echo "funkwhale: ${current_version} -> ${latest_version}"
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6c6832ae0547..e42ffc1f80c4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21263,6 +21263,8 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) SystemConfiguration;
   };
 
+  funkwhale = callPackage ../servers/web-apps/funkwhale { };
+
   fusionInventory = callPackage ../servers/monitoring/fusion-inventory { };
 
   gatling = callPackage ../servers/http/gatling { };
