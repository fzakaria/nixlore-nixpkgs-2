From: "davidak" <git@davidak.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] statping: init at 0.90.63
Date: Wed, 19 Aug 2020 22:52:21 +0000
Message-ID: <95822.patch.1c681bd5f3fb@nixpkgs.nixlore.dev>
In-Reply-To: <95822@nixpkgs.nixlore.dev>
References: <95822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95822/commits/1c681bd5f3fb9edda31010db2030ba133e9761ee
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/statping/default.nix | 56 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/servers/monitoring/statping/default.nix

diff --git a/pkgs/servers/monitoring/statping/default.nix b/pkgs/servers/monitoring/statping/default.nix
new file mode 100644
index 000000000000..ef60b18c55b5
--- /dev/null
+++ b/pkgs/servers/monitoring/statping/default.nix
@@ -0,0 +1,56 @@
+{ buildGoModule, mkYarnPackage, fetchFromGitHub, lib, tree }:
+
+let
+  version = "0.90.63";
+
+  src = fetchFromGitHub {
+    owner = "statping";
+    repo = "statping";
+    rev = "v${version}";
+    sha256 = "01cvl7xg8xfdqn5yvnllcg7ippdch9yi60vnvhlxam4dpfqvc1xi";
+  };
+
+  frontend = mkYarnPackage {
+    name = "statping-frontend";
+    src = "${src}/frontend";
+    packageJSON = "${src}/frontend/package.json";
+    yarnLock = "${src}/frontend/yarn.lock";
+    #yarnNix = ./yarndeps.nix;
+  };
+in buildGoModule rec {
+  pname = "statping";
+  inherit src version;
+
+  vendorSha256 = "1p45ld6r0iy7gbxbpwis78ygqi0h8cslgb4xcskygkc4aq9ksxr3";
+
+  postPatch = ''
+${tree}/bin/tree -L 4 ${frontend}
+echo XXXXXXXXXXXXXXXXXXXX
+    cp -r ${frontend}/libexec/statping/deps/statping source/dist
+    ls -la source/dist
+    cp -r ${src}/frontend/src/assets/scss source/dist/
+    cp ${src}/frontend/public/favicon.ico source/dist/
+    cp ${src}/frontend/public/robots.txt source/dist/
+    cp ${src}/frontend/public/banner.png source/dist/
+    cp -r ${src}/frontend/public/favicon source/dist/
+  '';
+
+  subPackages = [ "cmd" ];
+
+  # has no effect. binary still named cmd and `cmd version` empty
+  buildFlagsArray = [
+  "-tags=netgo"
+  "-o statping"
+  ''
+    -ldflags='-X main.VERSION=${version} -X main.COMMIT=${version}'
+  ''
+  ];
+
+  meta = with lib; {
+    description = "An open source server to monitor your web applications and all other HTTP, TCP, UDP and gRPC services";
+    homepage = "https://statping.com/";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ davidak ];
+    platforms = with platforms; linux ++ darwin;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c185b89c33be..36a8676a71ab 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16816,6 +16816,8 @@ in
 
   slurm-spank-x11 = callPackage ../servers/computing/slurm-spank-x11 { };
 
+  statping = callPackage ../servers/monitoring/statping { };
+
   systemd-journal2gelf = callPackage ../tools/system/systemd-journal2gelf { };
 
   syncserver = callPackage ../servers/syncserver { };
