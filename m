From: "the-furry-hubofeverything" <53921912+the-furry-hubofeverything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] flamenco: init at 3.5
Date: Fri, 13 Oct 2023 03:41:56 +0000
Message-ID: <260812.patch.df449172e128@nixpkgs.nixlore.dev>
In-Reply-To: <260812@nixpkgs.nixlore.dev>
References: <260812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260812/commits/df449172e12888ec0af5ad1554e31da99d001bf9
X-GitHub-Login: the-furry-hubofeverything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flamenco/package.nix | 95 ++++++++++++++++++++++++++++
 1 file changed, 95 insertions(+)
 create mode 100644 pkgs/by-name/fl/flamenco/package.nix

diff --git a/pkgs/by-name/fl/flamenco/package.nix b/pkgs/by-name/fl/flamenco/package.nix
new file mode 100644
index 000000000000..fd08a00e5235
--- /dev/null
+++ b/pkgs/by-name/fl/flamenco/package.nix
@@ -0,0 +1,95 @@
+{ lib
+, buildGoModule
+, fetchFromGitea
+, fetchYarnDeps
+, fixup-yarn-lock
+, makeWrapper
+, blender
+, ffmpeg
+, go
+, oapi-codegen
+, mockgen
+, nodejs
+, yarn
+, prefetch-yarn-deps
+}:
+let
+ version = "3.5";
+in buildGoModule rec {
+  pname = "flamenco";
+  inherit version;
+
+  src = fetchFromGitea {
+    domain = "projects.blender.org";
+    owner = "studio";
+    repo = "flamenco";
+    rev = "v${version}";
+    hash = "sha256-iAMQv4GzxS5PPQPrLCjBj7qd2HpAg91/BtMRoGTuJ5U=";
+  };
+
+  webappOfflineCache = fetchYarnDeps {
+    yarnLock = "${src}/web/app/yarn.lock";
+    hash = "sha256-QcfyiL2/ALkxZpJyiwyD7xNlkOCPu4THCyywwZ40H8s=";
+  };
+
+  vendorHash = "sha256-DJooc+rGQ61lxjqP5+5eyQe7x69R3ADOwHDMu6NbICQ=";
+
+  nativeBuildInputs = [
+    makeWrapper
+    go
+    oapi-codegen
+    mockgen
+    nodejs
+    yarn
+    prefetch-yarn-deps
+    fixup-yarn-lock
+  ];
+
+  buildInputs = [
+    blender
+    ffmpeg
+  ];
+
+  postConfigure = ''
+    export HOME=$(mktemp -d)
+    yarn config --offline set yarn-offline-mirror ${webappOfflineCache}
+    fixup-yarn-lock web/app/yarn.lock
+    cd web/app && yarn --offline --frozen-lockfile --ignore-platform --ignore-scripts --no-progress --non-interactive install && cd ../..
+    patchShebangs web
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    make -s webapp-static
+    make -s flamenco-manager-without-webapp GOOS=linux GOARCH=amd64
+    make -s flamenco-worker GOOS=linux GOARCH=amd64
+
+    runHook postBuild
+  '';
+
+  postInstall = ''
+    mkdir -p "$out/bin"
+    cp flamenco-manager flamenco-worker $out/bin
+  '';
+
+  postFixup = ''
+    for f in $out/bin/*
+    do
+      wrapProgram $f \
+        --set PATH ${lib.makeBinPath [
+      blender
+      ffmpeg
+    ]}
+    done
+  '';
+
+  meta = {
+    description = "Production render farm manager for Blender";
+    homepage = "https://flamenco.blender.org/";
+    license = lib.licenses.gpl3Only;
+    # TODO Wanted: maintainer for darwin
+    platforms = ["x86_64-linux"];
+    maintainers = with lib.maintainers; [hubble];
+  };
+}
