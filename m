From: "Zhaofeng Li" <hello@zhaofeng.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bgpalerter: init at 1.28.1
Date: Tue, 09 Mar 2021 03:24:36 +0000
Message-ID: <115474.patch.07ab899137f3@nixpkgs.nixlore.dev>
In-Reply-To: <115474@nixpkgs.nixlore.dev>
References: <115474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115474/commits/07ab899137f3876342c6ac2ee9e368ab73ec319d
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../servers/monitoring/bgpalerter/default.nix | 94 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 96 insertions(+)
 create mode 100644 pkgs/servers/monitoring/bgpalerter/default.nix

diff --git a/pkgs/servers/monitoring/bgpalerter/default.nix b/pkgs/servers/monitoring/bgpalerter/default.nix
new file mode 100644
index 000000000000..b6b2132b8ff5
--- /dev/null
+++ b/pkgs/servers/monitoring/bgpalerter/default.nix
@@ -0,0 +1,94 @@
+{ stdenv, pkgs, lib, fetchFromGitHub, makeWrapper, buildEnv, nodejs, nodePackages }:
+
+stdenv.mkDerivation rec {
+  name = "bgpalerter";
+  version = "1.28.1";
+
+  src = fetchFromGitHub {
+    owner = "nttgin";
+    repo = "BGPalerter";
+    rev = "v${version}";
+    sha256 = "sha256-Y0atkJfZxjUOGPQ3goXS/YD5SsX9ZjpbM0Nc5IuaFP4=";
+  };
+
+  nativeBuildInputs = [ makeWrapper nodejs ];
+
+  buildDependencies = with nodePackages; [
+    nodePackages."@babel/cli"
+    nodePackages."@babel/core"
+    nodePackages."@babel/node"
+    nodePackages."@babel/plugin-proposal-class-properties"
+    nodePackages."@babel/plugin-proposal-object-rest-spread"
+    nodePackages."@babel/plugin-transform-async-to-generator"
+    nodePackages."@babel/preset-env"
+    chai
+    chai-subset
+    mocha
+    pkg
+    read-last-lines
+    syslogd
+  ];
+
+  runtimeDependencies = with nodePackages; [
+    nodePackages."@sentry/node"
+    axios
+    batch-promises
+    brembo
+    deepmerge
+    fast-file-logger
+    https-proxy-agent
+    inquirer
+    ip-sub
+    js-yaml
+    kafkajs
+    md5
+    moment
+    nodemailer
+    path
+    restify
+    rpki-validator
+    semver
+    syslog-client
+    ws
+    yargs
+  ];
+
+  buildNode = buildEnv {
+    name = "bgpalerter-dev";
+    paths = buildDependencies ++ runtimeDependencies;
+  };
+  runtimeNode = buildEnv {
+    name = "bgpalerter-runtime";
+    paths = runtimeDependencies;
+  };
+
+  buildPhase = ''
+    runHook preBuild
+
+    ln -s ${buildNode}/lib/node_modules node_modules
+    export NODE_PATH="${buildNode}/lib/node_modules"
+    npm run compile
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share
+    cp -r dist $out/share/bgpalerter
+
+    makeWrapper '${nodejs}/bin/node' "$out/bin/bgpalerter" \
+      --set NODE_PATH "${runtimeNode}/lib/node_modules" \
+      --add-flags "$out/share/bgpalerter/index.js"
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Self-configuring BGP monitoring tool";
+    homepage = "https://github.com/nttgin/BGPalerter";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ zhaofengli ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 82a7c017efd0..80e7decb0d2b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -200,6 +200,8 @@ in
 
   bacnet-stack = callPackage ../tools/networking/bacnet-stack {};
 
+  bgpalerter = callPackage ../servers/monitoring/bgpalerter { };
+
   breakpad = callPackage ../development/misc/breakpad { };
 
   buf = callPackage ../development/tools/buf { };
