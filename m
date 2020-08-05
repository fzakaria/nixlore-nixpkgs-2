From: "Luc Perkins" <luc@blockfi.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] osm-cli: init at 0.1.0
Date: Wed, 05 Aug 2020 17:59:12 +0000
Message-ID: <94748.patch.922ffe725d21@nixpkgs.nixlore.dev>
In-Reply-To: <94748@nixpkgs.nixlore.dev>
References: <94748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94748/commits/922ffe725d21d7f6ed2e2bcb64e3626551b16dd2
X-GitHub-Login: lucperkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/osm/cli/default.nix    | 31 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/applications/networking/cluster/osm/cli/default.nix

diff --git a/pkgs/applications/networking/cluster/osm/cli/default.nix b/pkgs/applications/networking/cluster/osm/cli/default.nix
new file mode 100644
index 000000000000..63f0203bf30f
--- /dev/null
+++ b/pkgs/applications/networking/cluster/osm/cli/default.nix
@@ -0,0 +1,31 @@
+{ buildGoModule, fetchFromGitHub, stdenv }:
+
+let
+  pname = "osm-cli";
+  version = "0.1.0";
+  sha256 = "0hc63xvww4p4bqsq2ihz5in5ia9x7ibfa7ixd6fkxvdb1rbwxrx6";
+  vendorSha256 = "03qy4gl9lii4amsfg2y4ib5xwg74gri601pkfa3c7jwc034xf5kf";
+in buildGoModule {
+  inherit pname version vendorSha256;
+
+  src = fetchFromGitHub {
+    inherit sha256;
+
+    owner = "openservicemesh";
+    repo = "osm";
+    rev = "v${version}";
+  };
+
+  subPackages = [ "cmd/cli" ];
+
+  postInstall = ''
+    mv $out/bin/cli $out/bin/osm
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = "https://openservicemesh.io";
+    description = "The CLI for managing Open Service Mesh";
+    license = licenses.mit;
+    maintainers = with maintainers; [ lucperkins ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7124a0c34934..065c3d599b27 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2202,6 +2202,8 @@ in
 
   obinskit = callPackage ../applications/misc/obinskit {};
 
+  osm-cli = callPackage ../applications/networking/cluster/osm/cli {};
+
   pastel = callPackage ../applications/misc/pastel {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
