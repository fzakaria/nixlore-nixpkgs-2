From: "Ben Lovell" <ben.j.lovell@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] akkoma-frontends-/masto-fe: init at unstable-2023-04-14
Date: Fri, 05 May 2023 19:49:04 +0000
Message-ID: <230179.patch.47d37f2e9a05@nixpkgs.nixlore.dev>
In-Reply-To: <230179@nixpkgs.nixlore.dev>
References: <230179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230179/commits/47d37f2e9a05d92d1bc2bdf4320fbac0f2082582
X-GitHub-Login: socksy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix          |  6 ++
 pkgs/servers/akkoma/masto-fe/default.nix | 81 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  1 +
 3 files changed, 88 insertions(+)
 create mode 100644 pkgs/servers/akkoma/masto-fe/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 7586a34a64f6..986d42d32a57 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14894,6 +14894,12 @@
     githubId = 1437166;
     name = "Xia Bin";
   };
+  socksy = {
+    email = "ben+nix@lovell.io";
+    github = "socksy";
+    githubId = 511549;
+    name = "Ben Lovell";
+  };
   softinio = {
     email = "code@softinio.com";
     github = "softinio";
diff --git a/pkgs/servers/akkoma/masto-fe/default.nix b/pkgs/servers/akkoma/masto-fe/default.nix
new file mode 100644
index 000000000000..ea98cc8cf50e
--- /dev/null
+++ b/pkgs/servers/akkoma/masto-fe/default.nix
@@ -0,0 +1,81 @@
+{ lib, stdenv, fetchFromGitea, fetchYarnDeps, fixup_yarn_lock, yarn, nodejs
+, jpegoptim, oxipng, nodePackages }:
+
+stdenv.mkDerivation rec {
+  pname = "masto-fe";
+  version = "unstable-2023-04-14";
+
+  src = fetchFromGitea {
+    domain = "akkoma.dev";
+    owner = "AkkomaGang";
+    repo = "masto-fe";
+    rev = "0a6462682a706f04c5daa4a18f1fd78b307706b2";
+    hash = "sha256-KB3PdohnLtmMHDobYGdRjYkk2QUkgGwILf6LXRPGCUk";
+  };
+
+  offlineCache = fetchYarnDeps {
+    yarnLock = src + "/yarn.lock";
+    hash = "sha256-qg6hQNMGL7M+FOI89vIz+l3Xxd69LuWnbxuUw/on054";
+  };
+
+  nativeBuildInputs =
+    [ fixup_yarn_lock yarn nodejs jpegoptim oxipng nodePackages.svgo ];
+
+  postPatch = ''
+    # Build scripts assume to be used within a Git repository checkout
+    #sed -E -i '/^let commitHash =/,/;$/clet commitHash = "${
+      builtins.substring 0 7 src.rev
+    }";' \
+    #  build/webpack.prod.conf.js
+  '';
+
+  configurePhase = ''
+    runHook preConfigure
+
+    export HOME="$(mktemp -d)"
+
+    yarn config --offline set yarn-offline-mirror ${
+      lib.escapeShellArg offlineCache
+    }
+    fixup_yarn_lock yarn.lock
+
+    yarn install --offline --frozen-lockfile --ignore-platform --ignore-scripts --no-progress --non-interactive
+
+    runHook postConfigure
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    export NODE_ENV="production"
+    export NODE_OPTIONS="--openssl-legacy-provider"
+    yarn run build:production --offline
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    # (Losslessly) optimise compression of image artifacts
+    find public/packs -type f -name '*.jpg' -execdir ${jpegoptim}/bin/jpegoptim -w$NIX_BUILD_CORES {} \;
+    find public/packs -type f -name '*.png' -execdir ${oxipng}/bin/oxipng -o max -t $NIX_BUILD_CORES {} \;
+    find public/packs -type f -name '*.svg' -execdir ${nodePackages.svgo}/bin/svgo {} \;
+    find public/emoji -type f -name '*.svg' -execdir ${nodePackages.svgo}/bin/svgo {} \;
+
+
+    cp -R -v public $out
+    cp -R public/packs/sw.js $out/sw.js
+    cp -R public/packs $out/packs
+    cp -R public/emoji $out/emoji
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Mastodon FE for Akkoma";
+    homepage = "https://akkoma.dev/AkkomaGang/masto-fe/";
+    license = licenses.agpl3;
+    maintainers = with maintainers; [ socksy ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6116e0544a38..7a6676523d5e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1362,6 +1362,7 @@ with pkgs;
   akkoma = callPackage ../servers/akkoma { };
   akkoma-frontends = recurseIntoAttrs {
     akkoma-fe = callPackage ../servers/akkoma/akkoma-fe { };
+    masto-fe = callPackage ../servers/akkoma/masto-fe { };
     admin-fe = callPackage ../servers/akkoma/admin-fe { };
   };
   akkoma-emoji = recurseIntoAttrs {
