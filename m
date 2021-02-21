From: "Attila Lendvai" <attila@lendvai.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] WIP
Date: Sun, 21 Feb 2021 19:25:23 +0000
Message-ID: <113940.patch.c035ba3446d7@nixpkgs.nixlore.dev>
In-Reply-To: <113940@nixpkgs.nixlore.dev>
References: <113940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113940/commits/c035ba3446d7a922b50728115adfb0eaf31a853c
X-GitHub-Login: attila-lendvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/bee/bee-clef-keys     |  4 +-
 .../services/networking/bee/bee-clef.nix      | 20 ++++------
 nixos/modules/services/networking/bee/bee.nix | 37 ++++++-------------
 pkgs/applications/networking/bee/bee-clef.nix |  6 ++-
 pkgs/applications/networking/bee/bee.nix      | 22 +++++------
 5 files changed, 37 insertions(+), 52 deletions(-)

diff --git a/nixos/modules/services/networking/bee/bee-clef-keys b/nixos/modules/services/networking/bee/bee-clef-keys
index f4f7f6df3f84..7f51b1ac1d8a 100644
--- a/nixos/modules/services/networking/bee/bee-clef-keys
+++ b/nixos/modules/services/networking/bee/bee-clef-keys
@@ -7,7 +7,7 @@ Extracts the clef secret keys and the password from the data directory into the
     exit 1
 fi
 
-sharedDataDir="@dataDir@/@swarm@/"
+sharedDataDir="@dataDir@"
 dataDir="${sharedDataDir}/$1"
 
 _USER=$(whoami)
@@ -21,7 +21,7 @@ if command -v xclip >/dev/null 2>&1; then
     sudo sh -c "cat ${sharedDataDir}/password | xclip -selection c" && \
       echo "Password loaded into clipboard and ready to be pasted"
 else
-    sudo sh -c "install -o ${_USER} -g ${_GROUP} @dataDir@/password ${_HOME}/bee-clef-password-${_DATE}.txt" && \
+    sudo sh -c "install -o ${_USER} -g ${_GROUP} ${sharedDataDir}/password ${_HOME}/bee-clef-password-${_DATE}.txt" && \
       echo "Pass exported to ${_HOME}/bee-clef-password-${_DATE}.txt"
 fi
 
diff --git a/nixos/modules/services/networking/bee/bee-clef.nix b/nixos/modules/services/networking/bee/bee-clef.nix
index 3b9ed763b8f5..98652a39c7ae 100644
--- a/nixos/modules/services/networking/bee/bee-clef.nix
+++ b/nixos/modules/services/networking/bee/bee-clef.nix
@@ -9,15 +9,15 @@ let
   cfg = config.services.bee-clef;
 
   deriveDataDir = id:
-    "${cfg.dataDir}/${config.services.bee.swarm or ""}/${toString id}/";
+    if id == null then "${cfg.dataDir}" else "${cfg.dataDir}/${toString id}";
 
   makeSystemdTmpfilesEntry = id:
     let
-      dir = deriveDataDir id;
+      dataDir = deriveDataDir id;
     in
       [
-        "d '${dir}'          0750 ${cfg.user} ${cfg.group}"
-        "d '${dir}/keystore' 0700 ${cfg.user} ${cfg.group}"
+        "d '${dataDir}/'         0750 ${cfg.user} ${cfg.group}"
+        "d '${dataDir}/keystore' 0700 ${cfg.user} ${cfg.group}"
       ];
 
   makeSystemdServiceEntry = id:
@@ -191,17 +191,13 @@ in {
             '';
             inherit (pkgs.stdenv) shell;
             inherit (cfg) dataDir;
-            inherit (config.services.bee) swarm;
           };
         in [ bee-clef-cli-tools ];
 
-      systemd.tmpfiles.rules =
-        (concatLists (genList makeSystemdTmpfilesEntry instanceCount))
-        ++
-        [
-          "d '${cfg.dataDir}/' 0750 ${cfg.user} ${cfg.group}"
-          "d '${cfg.dataDir}/${config.services.bee.swarm or ""}/' 0750 ${cfg.user} ${cfg.group}"
-        ];
+      systemd.tmpfiles.rules = (concatLists (genList makeSystemdTmpfilesEntry instanceCount))
+                               ++ [
+                                 "d '${cfg.dataDir}/'         0750 ${cfg.user} ${cfg.group}"
+                               ];
 
       systemd.services = listToAttrs (genList makeSystemdServiceEntry instanceCount);
 
diff --git a/nixos/modules/services/networking/bee/bee.nix b/nixos/modules/services/networking/bee/bee.nix
index c9973431da13..c2fea6862c37 100644
--- a/nixos/modules/services/networking/bee/bee.nix
+++ b/nixos/modules/services/networking/bee/bee.nix
@@ -15,15 +15,6 @@ in {
   options = {
     services.bee = {
 
-      swarm = mkOption {
-        type = types.nullOr (types.enum [ "mainnet" "testnet" ]);
-        default = "testnet";
-        description = ''
-          Which swarm the bee node(s) should join. The value of this option will affect the default values of the following Bee settings: `chain-id`, `network-id`, `swap-endpoint`.
-          If you want to configure these options by hand, then set `config.services.bee.swarm` to `null`.
-        '';
-      };
-
       package = mkOption {
         type = types.package;
         default = pkgs.bee;
@@ -127,12 +118,15 @@ in {
       beeConfigFiles = forEach serviceEntries head;
 
       deriveDataDir = id:
-        "${cfg.dataDir}/${cfg.swarm or ""}/${toString id}/";
+        if id == null then "${cfg.dataDir}" else "${cfg.dataDir}/${toString id}";
 
       makeSystemdTmpfilesEntry = id:
-        [
-          "d '${deriveDataDir id}' 0750 ${cfg.user} ${cfg.group}"
-        ];
+        let
+          dataDir = deriveDataDir id;
+        in
+          [
+            "d '${dataDir}/'         0750 ${cfg.user} ${cfg.group}"
+          ];
 
       makeSystemdServiceEntry = id:
         let
@@ -142,9 +136,7 @@ in {
           configFile     = format.generate "bee.yaml" settings;
           settings       = cfg.settings // {
             data-dir = dataDir;
-            # TODO assert that these are not set by the user?
-            # TODO ideally, this should call the relevant function in bee-clef.nix... but how?
-            clef-signer-endpoint = "${config.services.bee-clef.dataDir}/${config.services.bee.swarm or ""}/${toString id}/clef.ipc";
+            clef-signer-endpoint = "${config.services.bee-clef.dataDir}/${toString id}/clef.ipc";
             p2p-addr       = ":${toString (cfg.p2pPortBase + id)}";
             api-addr       = ":${toString (cfg.apiPortBase + id)}";
             debug-api-addr = ":${toString (cfg.debugApiPortBase + id)}";
@@ -180,7 +172,7 @@ in {
             };
 
             preStart = with settings; ''
-              umask 0077
+              umask 0600
               if [ ! -f ${password-file} ]; then
                 < /dev/urandom tr -dc _A-Z-a-z-0-9 2> /dev/null | head -c32 > ${password-file}
                 echo "Initialized ${password-file} from /dev/urandom"
@@ -217,7 +209,7 @@ in {
           { assertion = (hasAttr "swap-endpoint" cfg.settings) || (cfg.settings.swap-enable or true == false);
             message = ''
               In a swap-enabled network a working Ethereum blockchain node is required. You must specify one using `services.bee.settings.swap-endpoint`. Disabling swap on the public network using `services.bee.settings.swap-enable = false` is not recommended, it's required for normal operation.
-              You may either run your own <link xlink:href="https://www.xdaichain.com/">xDai</link> node when connecting to the Swarm `mainnet`, or <link xlink:href="https://goerli.net/">Görli</link> node when connecting to the `testnet`, or you may also subscribe to a service that gives you access to these blockchains. Please visit <link xlink:href="https://docs.ethswarm.org/docs/working-with-bee/configuration#swap-endpoint">the official Bee documentation</link> for more information.
+              If you don't want to run your own Ethereum node then you can sign up at <link xlink:href="https://infura.io/"/> and create a "project" there for the Goerli Ethereum blockchain, and then use the URL they provide, something along the lines of `https://mainnet.infura.io/v3/[your-secret-here]`.
             '';
           }
         ];
@@ -226,14 +218,10 @@ in {
           optional (cfg.instanceCount > 1 && any (x: hasAttr x cfg.settings) ["data-dir" "clef-signer-endpoint" "p2p-addr" "api-addr" "debug-api-addr"])
             "You used `services.bee.instanceCount` to start multiple instances, but also specified one of the following bee config attributes that will be thus ignored: `api-addr` `data-dir` `debug-api-addr` `p2p-addr` `clef-signer-endpoint`.";
 
-        services.bee.settings = rec {
+        services.bee.settings = {
           password-file        = lib.mkDefault "/var/lib/bee/password";
           clef-signer-enable   = lib.mkDefault true;
-          mainnet              = lib.mkIf (cfg.swarm == "mainnet") true;
-          network-id           = lib.mkIf (cfg.swarm != null) {
-            testnet = 10;
-            mainnet = 1;
-          }.${cfg.swarm};
+          swap-endpoint        = lib.mkDefault "https://rpc.slock.it/goerli";
         };
 
         systemd.services = listToAttrs (forEach serviceEntries (x: elemAt x 1));
@@ -260,7 +248,6 @@ in {
           [
             "d '${dirOf cfg.settings.password-file}' 0750 ${cfg.user} ${cfg.group}"
             "d '${cfg.dataDir}/'                     0750 ${cfg.user} ${cfg.group}"
-            "d '${cfg.dataDir}/${cfg.swarm or ""}/'  0750 ${cfg.user} ${cfg.group}"
           ];
 
         users.users = optionalAttrs (cfg.user == "bee") {
diff --git a/pkgs/applications/networking/bee/bee-clef.nix b/pkgs/applications/networking/bee/bee-clef.nix
index fae4cf5cf8e5..cf008aa4582a 100644
--- a/pkgs/applications/networking/bee/bee-clef.nix
+++ b/pkgs/applications/networking/bee/bee-clef.nix
@@ -1,5 +1,7 @@
 { version ? "release", stdenv, lib, fetchFromGitHub, go-ethereum }:
 
+# TODO fix go-ethereum's version to the one specified in the upstream bee-clef package?
+
 let
 
   versionSpec = rec {
@@ -11,9 +13,9 @@ let
     };
     release = rec {
       pname = "bee-clef";
-      version = "0.5.0";
+      version = "0.6.0";
       rev = "v${version}";
-      hash = "sha256:1dr3ghj8l28mq9w03nv1lv2df54c6r5vnqnjksgzji0zb64nf0ja";
+      hash = "sha256:0dr3ghj8l28mq9w03nv1lv2df54c6r5vnqnjksgzji0zb64nf0ja";
     };
   }.${version};
 
diff --git a/pkgs/applications/networking/bee/bee.nix b/pkgs/applications/networking/bee/bee.nix
index d7d05f07b7d8..32926ae408be 100644
--- a/pkgs/applications/networking/bee/bee.nix
+++ b/pkgs/applications/networking/bee/bee.nix
@@ -9,15 +9,15 @@ let
       rev = "0c04cf56b0f7ce7d76be783d2484a5b824964b54";
       goVersionString = "g" + builtins.substring 0 9 rev;     # this seems to be some kind of standard of git describe --tags HEAD
       hash = "sha256:14j7s1k14k14yczyz08iv0nrfw82lbb0anxc756m1vfa15qa6kx2";
-      vendorSha256 = "sha256:1pvl88br6j26l4smm4kvi122127mna0r45hkg4ykpn902j2vwydd";
+      vendorSha256 = "sha256:09ym5rjlvhjpa2yif2ksjlj540ij2s62y802c5956csgwa5a2gnz";
     };
     release = rec {
       pname = "bee";
-      version = "1.0.0";
+      version = "1.1.0-rc1";
       rev = "v${version}";
-      goCommitTime = 1624280569;   # to produce it: git show -s --format=%ct ${rev}
-      hash = "sha256:14yk5z4lnz7mw875m6y0j43frl3gy8iy43i775z1a3hpycfvqnm9";
-      vendorSha256 = "sha256:1pvl88br6j26l4smm4kvi122127mna0r45hkg4ykpn902j2vwydd";
+      goCommitTime = 1628004442;   # to produce it: git show -s --format=%ct ${rev}
+      hash = "sha256:0csp875z5awx877ljpf86wjvwp40ys3004w8rlk83r8psz99pzz0";
+      vendorSha256 = "sha256:09ym5rjlvhjpa2yif2ksjlj540ij2s62y802c5956csgwa5a2gnz";
     };
   }.${version};
 
@@ -39,12 +39,12 @@ buildGo115Module {
 
   subPackages = [ "cmd/bee" ];
 
-  # no symbol table, no debug info, and pass the commit for the version string
-  buildFlags = "-ldflags -s -ldflags -w -ldflags"
-               + lib.optionalString ( lib.hasAttr "goVersionString" versionSpec)
-                 " -X=github.com/ethersphere/bee.commit=${versionSpec.goVersionString}"
-               + lib.optionalString ( lib.hasAttr "goCommitTime" versionSpec)
-                 " -X=github.com/ethersphere/bee.commitTime=${toString versionSpec.goCommitTime}";
+  # no symbol table, no debug info, and pass the commit info (for the version string and the outdated warning)
+  buildFlags = "-ldflags -s -ldflags -w"
+               + lib.optionalString (lib.hasAttr "goVersionString" versionSpec)
+                 " -ldflags -X=github.com/ethersphere/bee.commitHash=${versionSpec.goVersionString}"
+               + lib.optionalString (lib.hasAttr "goCommitTime" versionSpec)
+                 " -ldflags -X=github.com/ethersphere/bee.commitTime=${toString versionSpec.goCommitTime}";
 
   # Mimic the bee Makefile: without disabling CGO, two (transitive and
   # unused) dependencies would fail to compile.
