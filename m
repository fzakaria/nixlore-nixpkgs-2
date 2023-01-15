From: "Kylie McClain" <kylie@somas.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodePackages.nxapi: init at 1.6.0
Date: Sun, 15 Jan 2023 21:13:37 +0000
Message-ID: <210982.patch.0557cbdf1bbe@nixpkgs.nixlore.dev>
In-Reply-To: <210982@nixpkgs.nixlore.dev>
References: <210982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210982/commits/0557cbdf1bbe79ec5a225aa3af07d603472da6c8
X-GitHub-Login: somasis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node-packages/node-packages.json          |   1 +
 .../node-packages/node-packages.nix           | 209 ++++++++++++++++++
 pkgs/development/node-packages/overrides.nix  |   9 +
 3 files changed, 219 insertions(+)

diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index d686311dd55c..c6c3ee4660fd 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -241,6 +241,7 @@
 , "npm-check-updates"
 , "npm-merge-driver"
 , "nrm"
+, "nxapi"
 , "ocaml-language-server"
 , "orval"
 , "parcel-bundler"
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
index c7695c982218..c66f0f285e13 100644
--- a/pkgs/development/node-packages/node-packages.nix
+++ b/pkgs/development/node-packages/node-packages.nix
@@ -28788,6 +28788,15 @@ let
         sha512 = "cK6rH1PuGjSjpmEQbnpuTxq1Yv8B89SotyKUFcr4RhnsiZnfBfDOev7DD7v5vhtEyyj51NuMWFoRJzgy/m08Uw==";
       };
     };
+    "discord-rpc-4.0.1" = {
+      name = "discord-rpc";
+      packageName = "discord-rpc";
+      version = "4.0.1";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/discord-rpc/-/discord-rpc-4.0.1.tgz";
+        sha512 = "HOvHpbq5STRZJjQIBzwoKnQ0jHplbEWFWlPDwXXKm/bILh4nzjcg7mNqll0UY7RsjFoaXA7e/oYb/4lvpda2zA==";
+      };
+    };
     "diskusage-ng-1.0.2" = {
       name = "diskusage-ng";
       packageName = "diskusage-ng";
@@ -30365,6 +30374,15 @@ let
         sha512 = "+h1lkLKhZMTYjog1VEpJNG7NZJWcuc2DDk/qsqSTRRCOXiLjeQ1d1/udrUGhqMxUgAlwKNZ0cf2uqan5GLuS2A==";
       };
     };
+    "env-paths-3.0.0" = {
+      name = "env-paths";
+      packageName = "env-paths";
+      version = "3.0.0";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/env-paths/-/env-paths-3.0.0.tgz";
+        sha512 = "dtJUTepzMW3Lm/NPxRf3wP4642UWhjL2sQxc+ym2YMj1m/H2zDNQOlezafzkHwn6sMstjHTwG6iQQsctDW/b1A==";
+      };
+    };
     "env-string-1.0.1" = {
       name = "env-string";
       packageName = "env-string";
@@ -53608,6 +53626,15 @@ let
         sha512 = "NI30KmynAIpKtvl3XaLE/Q/hPUNfh2bFM0U9zgWyIVzBUL/fh1EMk2/rTAqWY6KXrX8jqusVA6avPJ6I2S9B4w==";
       };
     };
+    "node-persist-3.1.0" = {
+      name = "node-persist";
+      packageName = "node-persist";
+      version = "3.1.0";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/node-persist/-/node-persist-3.1.0.tgz";
+        sha512 = "/j+fd/u71wNgKf3V2bx4tnDm+3GvLnlCuvf2MXbJ3wern+67IAb6zN9Leu1tCWPlPNZ+v1hLSibVukkPK2HqJw==";
+      };
+    };
     "node-polyglot-1.0.0" = {
       name = "node-polyglot";
       packageName = "node-polyglot";
@@ -64391,6 +64418,16 @@ let
         sha512 = "Ca1loTkt5v1zZYBOCHDLiw21A/68iWbukmoCqauoczcXOBz14U8/tBeTa78ftdmrk7TgJIjLqbq5B8w3MettlQ==";
       };
     };
+    "register-scheme-git+ssh://git@github.com/devsnek/node-register-scheme.git#e7cc9a63a1f512565da44cb57316d9fb10750e17" = {
+      name = "register-scheme";
+      packageName = "register-scheme";
+      version = "0.0.2";
+      src = fetchgit {
+        url = "ssh://git@github.com/devsnek/node-register-scheme.git";
+        rev = "e7cc9a63a1f512565da44cb57316d9fb10750e17";
+        sha256 = "c6ef499a1b027a7a81e00de2f41508c1a1ae73cf32eeacca50b05ea93f639e48";
+      };
+    };
     "registry-auth-token-3.3.2" = {
       name = "registry-auth-token";
       packageName = "registry-auth-token";
@@ -69701,6 +69738,15 @@ let
         sha512 = "UEhtLWA8fDQuExOKpT3FLa7Rk238G5Bm3wGAxbvnah3H2X6yEL4blIkAsc38wNwMXBwQFRYE6l0Q9X0t1izOxA==";
       };
     };
+    "splatnet3-types-0.2.20221212221842" = {
+      name = "splatnet3-types";
+      packageName = "splatnet3-types";
+      version = "0.2.20221212221842";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/splatnet3-types/-/splatnet3-types-0.2.20221212221842.tgz";
+        sha512 = "A/fs/0mUBpdH2q2ye7z5fbUFOFJdmD9t0j36RZ0fpTm8hiA0orjZ15l8FJ1gZTo8xVtzYbA9cQWjq/dth0nPmw==";
+      };
+    };
     "split-0.2.10" = {
       name = "split";
       packageName = "split";
@@ -127365,6 +127411,169 @@ in
     bypassCache = true;
     reconstructLock = true;
   };
+  nxapi = nodeEnv.buildNodePackage {
+    name = "nxapi";
+    packageName = "nxapi";
+    version = "1.6.0";
+    src = fetchurl {
+      url = "https://registry.npmjs.org/nxapi/-/nxapi-1.6.0.tgz";
+      sha512 = "1gd4djmfs3lq9ks8hvgxzgn5jacm3lfd295ymb7wqa4qvbvmck4n3pb0bmdgs8csyghrvig65iv23bq816h51djybrfdz2l7px2dwjk";
+    };
+    dependencies = [
+      sources."accepts-1.3.8"
+      sources."ansi-regex-5.0.1"
+      sources."ansi-styles-4.3.0"
+      sources."array-flatten-1.1.1"
+      sources."bindings-1.5.0"
+      (sources."body-parser-1.20.1" // {
+        dependencies = [
+          sources."debug-2.6.9"
+          sources."ms-2.0.0"
+        ];
+      })
+      sources."bytes-3.1.2"
+      sources."call-bind-1.0.2"
+      sources."cli-table-0.3.11"
+      sources."cliui-8.0.1"
+      sources."color-convert-2.0.1"
+      sources."color-name-1.1.4"
+      sources."colors-1.0.3"
+      sources."content-disposition-0.5.4"
+      sources."content-type-1.0.4"
+      sources."cookie-0.5.0"
+      sources."cookie-signature-1.0.6"
+      sources."data-uri-to-buffer-4.0.0"
+      sources."debug-4.3.4"
+      sources."depd-2.0.0"
+      sources."destroy-1.2.0"
+      (sources."discord-rpc-4.0.1" // {
+        dependencies = [
+          sources."node-fetch-2.6.7"
+        ];
+      })
+      sources."dotenv-16.0.3"
+      sources."dotenv-expand-9.0.0"
+      sources."ee-first-1.1.1"
+      sources."emoji-regex-8.0.0"
+      sources."encodeurl-1.0.2"
+      sources."env-paths-3.0.0"
+      sources."escalade-3.1.1"
+      sources."escape-html-1.0.3"
+      sources."etag-1.8.1"
+      sources."eventsource-2.0.2"
+      (sources."express-4.18.2" // {
+        dependencies = [
+          sources."debug-2.6.9"
+          sources."ms-2.0.0"
+        ];
+      })
+      sources."fetch-blob-3.2.0"
+      sources."file-uri-to-path-1.0.0"
+      (sources."finalhandler-1.2.0" // {
+        dependencies = [
+          sources."debug-2.6.9"
+          sources."ms-2.0.0"
+        ];
+      })
+      sources."formdata-polyfill-4.0.10"
+      sources."forwarded-0.2.0"
+      sources."fresh-0.5.2"
+      sources."function-bind-1.1.1"
+      sources."get-caller-file-2.0.5"
+      sources."get-intrinsic-1.1.3"
+      sources."growly-1.3.0"
+      sources."has-1.0.3"
+      sources."has-flag-4.0.0"
+      sources."has-symbols-1.0.3"
+      sources."http-errors-2.0.0"
+      sources."iconv-lite-0.4.24"
+      sources."inherits-2.0.4"
+      sources."ipaddr.js-1.9.1"
+      sources."is-docker-2.2.1"
+      sources."is-fullwidth-code-point-3.0.0"
+      sources."is-wsl-2.2.0"
+      sources."isexe-2.0.0"
+      sources."lru-cache-6.0.0"
+      sources."media-typer-0.3.0"
+      sources."merge-descriptors-1.0.1"
+      sources."methods-1.1.2"
+      sources."mime-db-1.52.0"
+      sources."mime-types-2.1.35"
+      sources."mkdirp-1.0.4"
+      sources."ms-2.1.2"
+      sources."mute-stream-0.0.8"
+      sources."negotiator-0.6.3"
+      sources."node-addon-api-1.7.2"
+      sources."node-domexception-1.0.0"
+      sources."node-fetch-3.3.0"
+      (sources."node-notifier-10.0.1" // {
+        dependencies = [
+          sources."semver-7.3.8"
+        ];
+      })
+      sources."node-persist-3.1.0"
+      sources."object-inspect-1.12.2"
+      sources."on-finished-2.4.1"
+      sources."parseurl-1.3.3"
+      sources."path-to-regexp-0.1.7"
+      sources."proxy-addr-2.0.7"
+      sources."qs-6.11.0"
+      sources."range-parser-1.2.1"
+      sources."raw-body-2.5.1"
+      sources."read-1.0.7"
+      sources."register-scheme-git+ssh://git@github.com/devsnek/node-register-scheme.git#e7cc9a63a1f512565da44cb57316d9fb10750e17"
+      sources."require-directory-2.1.1"
+      sources."safe-buffer-5.2.1"
+      sources."safer-buffer-2.1.2"
+      (sources."send-0.18.0" // {
+        dependencies = [
+          (sources."debug-2.6.9" // {
+            dependencies = [
+              sources."ms-2.0.0"
+            ];
+          })
+          sources."mime-1.6.0"
+          sources."ms-2.1.3"
+        ];
+      })
+      sources."serve-static-1.15.0"
+      sources."setprototypeof-1.2.0"
+      sources."shellwords-0.1.1"
+      sources."side-channel-1.0.4"
+      sources."splatnet3-types-0.2.20221212221842"
+      sources."statuses-2.0.1"
+      sources."string-width-4.2.3"
+      sources."strip-ansi-6.0.1"
+      sources."supports-color-8.1.1"
+      sources."toidentifier-1.0.1"
+      sources."tr46-0.0.3"
+      sources."tslib-2.4.1"
+      sources."type-is-1.6.18"
+      sources."unpipe-1.0.0"
+      sources."utils-merge-1.0.1"
+      sources."uuid-8.3.2"
+      sources."vary-1.1.2"
+      sources."web-streams-polyfill-3.2.1"
+      sources."webidl-conversions-3.0.1"
+      sources."whatwg-url-5.0.0"
+      sources."which-2.0.2"
+      sources."wrap-ansi-7.0.0"
+      sources."ws-7.5.9"
+      sources."y18n-5.0.8"
+      sources."yallist-4.0.0"
+      sources."yargs-17.6.2"
+      sources."yargs-parser-21.1.1"
+    ];
+    buildInputs = globalBuildInputs;
+    meta = {
+      description = "Nintendo Switch app APIs";
+      homepage = "https://gitlab.fancy.org.uk/samuel/nxapi";
+      license = "AGPL-3.0-or-later";
+    };
+    production = true;
+    bypassCache = true;
+    reconstructLock = true;
+  };
   ocaml-language-server = nodeEnv.buildNodePackage {
     name = "ocaml-language-server";
     packageName = "ocaml-language-server";
diff --git a/pkgs/development/node-packages/overrides.nix b/pkgs/development/node-packages/overrides.nix
index f7bab3a9321f..0866a5aac420 100644
--- a/pkgs/development/node-packages/overrides.nix
+++ b/pkgs/development/node-packages/overrides.nix
@@ -354,6 +354,15 @@ final: prev: {
     '';
   };
 
+  nxapi = prev.nxapi.override {
+    nativeBuildInputs = [ pkgs.buildPackages.makeWrapper ];
+
+    # Disable checking for updates at runtime.
+    postInstall = ''
+      wrapProgram "$out/bin/nxapi" --set NXAPI_SKIP_UPDATE_CHECK 1
+    '';
+  };
+
   parcel = prev.parcel.override {
     buildInputs = [ final.node-gyp-build ];
     preRebuild = ''
