From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] nodePackages.git-ssb: drop
Date: Mon, 21 Aug 2023 18:53:15 +0000
Message-ID: <250592.patch.04689c66dfe2@nixpkgs.nixlore.dev>
In-Reply-To: <250592@nixpkgs.nixlore.dev>
References: <250592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250592/commits/04689c66dfe2d896a90b80bf58c107e6556920d7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was marked broken in May 2020:
https://github.com/NixOS/nixpkgs/commit/db062297cb47cb811021d527582d7a360ba1bd86
---
 pkgs/development/node-packages/aliases.nix    |   1 +
 .../node-packages/node-packages.json          |   1 -
 .../node-packages/node-packages.nix           | 197 ------------------
 pkgs/development/node-packages/overrides.nix  |   5 -
 4 files changed, 1 insertion(+), 203 deletions(-)

diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
index c5fdcbb761ac9..e3a3735e23100 100644
--- a/pkgs/development/node-packages/aliases.nix
+++ b/pkgs/development/node-packages/aliases.nix
@@ -63,6 +63,7 @@ mapAliases {
   eslint_d = pkgs.eslint_d; # Added 2023-05-26
   inherit (pkgs) firebase-tools; # added 2023-08-18
   flood = pkgs.flood; # Added 2023-07-25
+  git-ssb = throw "git-ssb was removed because it was broken"; # added 2023-08-21
   inherit (pkgs) graphqurl; # added 2023-08-19
   gtop = pkgs.gtop; # added 2023-07-31
   inherit (pkgs) htmlhint; # added 2023-08-19
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index 4f30a9048c129..76f0aab453bbb 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -132,7 +132,6 @@
 , "generator-code"
 , "get-graphql-schema"
 , "git-run"
-, "git-ssb"
 , "git-standup"
 , "@gitbeaker/cli"
 , "gitmoji-cli"
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
index fec6d4374e993..b51cefd28016c 100644
--- a/pkgs/development/node-packages/node-packages.nix
+++ b/pkgs/development/node-packages/node-packages.nix
@@ -100936,203 +100936,6 @@ in
     bypassCache = true;
     reconstructLock = true;
   };
-  git-ssb = nodeEnv.buildNodePackage {
-    name = "git-ssb";
-    packageName = "git-ssb";
-    version = "2.3.6";
-    src = fetchurl {
-      url = "https://registry.npmjs.org/git-ssb/-/git-ssb-2.3.6.tgz";
-      sha512 = "xH6KEeJaUJDB8FAov4OdYxb4GuMOTcKdJ+xW5SUGLEuXfBLgyS0zUeeYVIUS8qvM3gf7w+W35WRwwK4d0InqxQ==";
-    };
-    dependencies = [
-      sources."asyncmemo-1.0.0"
-      sources."bufferutil-4.0.7"
-      sources."chloride-2.4.1"
-      sources."chloride-test-1.2.4"
-      sources."clarify-error-1.0.0"
-      sources."commander-2.20.3"
-      sources."debug-4.3.4"
-      sources."deep-extend-0.6.0"
-      sources."diff-3.5.0"
-      sources."discontinuous-range-1.0.0"
-      sources."ed2curve-0.1.4"
-      sources."emoji-named-characters-1.0.2"
-      sources."explain-error-1.0.4"
-      sources."generate-function-2.3.1"
-      sources."generate-object-property-1.2.0"
-      sources."git-packidx-parser-1.0.0"
-      sources."git-remote-ssb-2.0.4"
-      sources."git-ssb-web-2.8.0"
-      sources."hashlru-2.3.0"
-      sources."highlight.js-9.18.5"
-      sources."increment-buffer-1.0.1"
-      sources."inherits-2.0.4"
-      sources."ini-1.3.8"
-      sources."ip-1.1.8"
-      sources."is-canonical-base64-1.1.1"
-      sources."is-my-ip-valid-1.0.1"
-      sources."is-my-json-valid-2.20.6"
-      sources."is-property-1.0.2"
-      sources."is-valid-domain-0.0.20"
-      sources."json-buffer-2.0.11"
-      sources."jsonpointer-5.0.1"
-      sources."kvgraph-0.1.0"
-      sources."kvset-1.0.0"
-      sources."libsodium-0.7.11"
-      sources."libsodium-wrappers-0.7.11"
-      sources."lodash.get-4.4.2"
-      sources."looper-4.0.0"
-      sources."lrucache-1.0.3"
-      sources."mime-db-1.52.0"
-      sources."mime-types-2.1.35"
-      sources."minimist-1.2.8"
-      sources."mkdirp-0.5.6"
-      sources."moment-2.29.4"
-      sources."moo-0.5.2"
-      sources."ms-2.1.2"
-      sources."multicb-1.2.2"
-      sources."multiserver-3.8.2"
-      sources."multiserver-address-1.0.1"
-      sources."multiserver-scopes-2.0.0"
-      sources."muxrpc-6.7.3"
-      sources."nearley-2.20.1"
-      sources."node-gyp-build-4.6.0"
-      sources."node-polyglot-1.0.0"
-      sources."non-private-ip-2.2.0"
-      sources."os-homedir-1.0.2"
-      sources."packet-stream-2.0.6"
-      sources."packet-stream-codec-1.2.0"
-      sources."pako-1.0.11"
-      sources."private-box-0.3.1"
-      sources."progress-1.1.8"
-      sources."pull-block-filter-1.0.0"
-      sources."pull-box-stream-1.0.13"
-      sources."pull-buffered-0.3.4"
-      sources."pull-cache-0.0.0"
-      sources."pull-cat-1.1.11"
-      sources."pull-core-1.1.0"
-      sources."pull-git-pack-1.0.2"
-      (sources."pull-git-pack-concat-0.2.1" // {
-        dependencies = [
-          sources."looper-3.0.0"
-        ];
-      })
-      sources."pull-git-packidx-parser-1.0.0"
-      sources."pull-git-remote-helper-2.0.0"
-      sources."pull-git-repo-1.2.1"
-      sources."pull-goodbye-0.0.3"
-      sources."pull-handshake-1.1.4"
-      sources."pull-hash-1.0.0"
-      sources."pull-hyperscript-0.2.2"
-      (sources."pull-identify-filetype-1.1.0" // {
-        dependencies = [
-          sources."pull-stream-2.28.4"
-        ];
-      })
-      sources."pull-kvdiff-0.0.0"
-      sources."pull-looper-1.0.0"
-      sources."pull-many-1.0.9"
-      sources."pull-paginate-1.0.0"
-      sources."pull-pair-1.1.0"
-      sources."pull-paramap-1.2.2"
-      sources."pull-pushable-2.2.0"
-      sources."pull-reader-1.3.1"
-      sources."pull-skip-footer-0.1.0"
-      sources."pull-stream-3.7.0"
-      (sources."pull-through-1.0.18" // {
-        dependencies = [
-          sources."looper-3.0.0"
-        ];
-      })
-      sources."pull-websocket-3.4.2"
-      sources."punycode-1.4.1"
-      sources."railroad-diagrams-1.0.0"
-      sources."randexp-0.4.6"
-      sources."rc-1.2.8"
-      sources."relative-url-1.0.2"
-      sources."remove-markdown-0.1.0"
-      sources."ret-0.1.15"
-      sources."safe-buffer-5.2.1"
-      sources."secret-handshake-1.1.21"
-      sources."semver-5.7.2"
-      sources."separator-escape-0.0.1"
-      sources."sha.js-2.4.5"
-      sources."smart-buffer-4.2.0"
-      (sources."socks-2.7.1" // {
-        dependencies = [
-          sources."ip-2.0.0"
-        ];
-      })
-      sources."sodium-browserify-1.3.0"
-      (sources."sodium-browserify-tweetnacl-0.2.6" // {
-        dependencies = [
-          sources."sha.js-2.4.11"
-          sources."tweetnacl-1.0.3"
-        ];
-      })
-      sources."sodium-chloride-1.1.2"
-      sources."sodium-native-3.4.1"
-      sources."split-buffer-1.0.0"
-      sources."ssb-avatar-0.2.0"
-      sources."ssb-caps-1.1.0"
-      (sources."ssb-client-4.9.0" // {
-        dependencies = [
-          (sources."ssb-config-3.4.6" // {
-            dependencies = [
-              sources."ssb-keys-8.5.0"
-            ];
-          })
-        ];
-      })
-      (sources."ssb-config-2.3.9" // {
-        dependencies = [
-          sources."non-private-ip-1.4.4"
-        ];
-      })
-      sources."ssb-git-0.5.0"
-      sources."ssb-git-repo-2.8.3"
-      sources."ssb-issues-1.0.0"
-      sources."ssb-keys-7.2.2"
-      sources."ssb-marked-0.6.0"
-      (sources."ssb-mentions-0.1.2" // {
-        dependencies = [
-          sources."ssb-marked-0.5.4"
-        ];
-      })
-      (sources."ssb-msg-schemas-6.3.0" // {
-        dependencies = [
-          sources."pull-stream-2.27.0"
-        ];
-      })
-      sources."ssb-msgs-5.2.0"
-      sources."ssb-pull-requests-1.0.0"
-      sources."ssb-ref-2.16.0"
-      sources."ssb-typescript-2.8.0"
-      sources."ssb-uri2-2.4.1"
-      (sources."stream-to-pull-stream-1.7.3" // {
-        dependencies = [
-          sources."looper-3.0.0"
-        ];
-      })
-      sources."strip-json-comments-2.0.1"
-      sources."through-2.2.7"
-      sources."tweetnacl-0.14.5"
-      sources."tweetnacl-auth-0.3.1"
-      sources."typedarray-to-buffer-4.0.0"
-      sources."utf-8-validate-5.0.10"
-      sources."ws-7.5.9"
-      sources."xtend-4.0.2"
-    ];
-    buildInputs = globalBuildInputs;
-    meta = {
-      description = "git hosting on secure-scuttlebutt (ssb)";
-      homepage = "https://git-ssb.celehner.com/%25n92DiQh7ietE%2BR%2BX%2FI403LQoyf2DtR3WQfCkDKlheQU%3D.sha256";
-      license = "Fair";
-    };
-    production = true;
-    bypassCache = true;
-    reconstructLock = true;
-  };
   git-standup = nodeEnv.buildNodePackage {
     name = "git-standup";
     packageName = "git-standup";
diff --git a/pkgs/development/node-packages/overrides.nix b/pkgs/development/node-packages/overrides.nix
index 7333d96bf4f6d..9daa4eceebbba 100644
--- a/pkgs/development/node-packages/overrides.nix
+++ b/pkgs/development/node-packages/overrides.nix
@@ -116,11 +116,6 @@ final: prev: {
   };
 
 
-  git-ssb = prev.git-ssb.override (oldAttrs: {
-    buildInputs = [ final.node-gyp-build ];
-    meta = oldAttrs.meta // { broken = since "10"; };
-  });
-
   graphite-cli = prev."@withgraphite/graphite-cli".override {
     name = "graphite-cli";
     nativeBuildInputs = with pkgs; [ installShellFiles pkg-config ];
