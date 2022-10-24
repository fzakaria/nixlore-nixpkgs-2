From: "Soner Sayakci" <s.sayakci@shopware.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] coder: fix web frontend building
Date: Mon, 24 Oct 2022 20:11:06 +0000
Message-ID: <197613.patch.0566d27d03a7@nixpkgs.nixlore.dev>
In-Reply-To: <197613@nixpkgs.nixlore.dev>
References: <197613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197613/commits/0566d27d03a7b9c285045f57004a6ba2c2613454
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/coder/default.nix | 76 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 +
 2 files changed, 78 insertions(+)
 create mode 100644 pkgs/applications/misc/coder/default.nix

diff --git a/pkgs/applications/misc/coder/default.nix b/pkgs/applications/misc/coder/default.nix
new file mode 100644
index 000000000000..264aa979e383
--- /dev/null
+++ b/pkgs/applications/misc/coder/default.nix
@@ -0,0 +1,76 @@
+{ lib, pkgs, fetchFromGitHub, installShellFiles, buildGoModule, fetchYarnDeps }:
+
+let
+  pname = "coder";
+  version = "0.10.2";
+
+  src = fetchFromGitHub {
+    owner = "coder";
+    repo = "coder";
+    rev = "v${version}";
+    sha256 = "sha256-h5bN75agNocRAjShbufRCJr45huYJOzCBd4OcGpF4C4=";
+  };
+  
+  offlineCache = fetchYarnDeps {
+    yarnLock = src + "/site/yarn.lock";
+    sha256 = "sha256-uDNPRQTpsgxyC5ks+2Qq/wiKjkbjWwSO+cJc5X6qmAA=";
+  };
+
+  yarn16 = pkgs.yarn.override { nodejs = pkgs.nodejs-16_x; };
+  nodePackages16 = pkgs.nodePackages.override { nodejs = pkgs.nodejs-16_x; };
+in
+buildGoModule rec {
+  inherit pname version src;
+
+  subPackages = [ "cmd/coder" ];
+
+  vendorSha256 = "sha256-+3Zy0zArCXkvD4ogfKdu9W9gJXveAhwFXKG1VRDvOkI=";
+
+  # Flags as provided by the build automation of the project:
+  #   https://github.com/coder/coder/blob/075e891f287b27cdb481a48e129f20a1e6a7de12/scripts/build_go.sh#L89
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/coder/coder/buildinfo.tag=${version}"
+  ];
+
+  preBuild = ''
+    export HOME=$(mktemp -d)
+    mkdir -p $HOME
+
+    cd site
+    yarn config --offline set yarn-offline-mirror ${offlineCache}
+    fixup_yarn_lock yarn.lock
+
+    # node-gyp tries to download always the headers and fails: https://github.com/NixOS/nixpkgs/issues/195404
+    yarn remove --offline jest-canvas-mock canvas
+
+    NODE_ENV=production node node_modules/.bin/vite build
+    cd ..
+  '';
+
+  tags = [ "embed" ];
+
+  nativeBuildInputs = with pkgs; [ 
+    fixup_yarn_lock 
+    nodejs-16_x
+    yarn16 
+    nodePackages16.node-pre-gyp 
+    python3 
+    pkg-config
+    installShellFiles
+  ];
+
+  postInstall = ''
+    installShellCompletion --cmd coder \
+      --bash <($out/bin/coder completion bash) \
+      --zsh <($out/bin/coder completion zsh)
+  '';
+
+  meta = with lib; {
+    description = "Software development on any infrastructure";
+    license = licenses.agpl3Only;
+    homepage = "https://coder.com/";
+    maintainers = with maintainers; [ shyim ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d3fd46c92d9d..2d5ff0e522b8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4174,6 +4174,8 @@ with pkgs;
     electron = electron_11;
   };
 
+  coder = callPackage ../applications/misc/coder {};
+
   contrast = callPackage ../applications/accessibility/contrast { };
 
   cplex = callPackage ../applications/science/math/cplex (config.cplex or {});
