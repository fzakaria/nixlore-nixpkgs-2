From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] influx-cli: init at 2.2.1
Date: Wed, 15 Dec 2021 09:42:28 +0000
Message-ID: <150815.patch.7d7131338c54@nixpkgs.nixlore.dev>
In-Reply-To: <150815@nixpkgs.nixlore.dev>
References: <150815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150815/commits/7d7131338c5440ed7b0a86df8cd93a632d1e442e
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/influxdb2/cli.nix | 48 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  1 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/servers/nosql/influxdb2/cli.nix

diff --git a/pkgs/servers/nosql/influxdb2/cli.nix b/pkgs/servers/nosql/influxdb2/cli.nix
new file mode 100644
index 000000000000..6e0bfde5ab81
--- /dev/null
+++ b/pkgs/servers/nosql/influxdb2/cli.nix
@@ -0,0 +1,48 @@
+{ buildGoModule
+, buildGoPackage
+, fetchFromGitHub
+, lib
+}:
+
+let
+  version = "2.2.1";
+  shorthash = "31ac783"; # git rev-parse --short HEAD with the release checked out
+
+  src = fetchFromGitHub {
+    owner = "influxdata";
+    repo = "influx-cli";
+    rev = "v${version}";
+    sha256 = "sha256-9FUchI93xLpQwtpbr5S3GfVrApHaemwbnRPIfAWmG6Y=";
+  };
+
+in buildGoModule {
+  pname = "influx-cli";
+  version = version;
+  src = src;
+
+  vendorSha256 = "sha256-G9S7gAuDNwxADekOr9AaXDkPDSXVlc9Fi4gdrKdy0rI=";
+  subPackages = [ "cmd/influx" ];
+
+  /*preBuild = ''
+    mkdir -p static/data
+    tar -xzf ${ui} -C static/data
+
+    grep -RI -e 'go:generate.*go-bindata' | cut -f1 -d: | while read -r filename; do
+      sed -i -e 's/go:generate.*go-bindata/go:generate go-bindata/' $filename
+      pushd $(dirname $filename)
+      go generate
+      popd
+    done
+  '';
+
+  tags = [ "assets" ];*/
+
+  ldflags = [ "-X main.commit=${shorthash}" "-X main.version=${version}" ];
+
+  meta = with lib; {
+    description = "CLI for managing resources in InfluxDB v2";
+    license = licenses.mit;
+    homepage = "https://influxdata.com/";
+    maintainers = with maintainers; [ abbradar ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fa04903087f7..3d877af4bbe3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21316,6 +21316,7 @@ with pkgs;
 
   influxdb = callPackage ../servers/nosql/influxdb { };
   influxdb2 = callPackage ../servers/nosql/influxdb2 { };
+  influx-cli = callPackage ../servers/nosql/influxdb2/cli.nix { };
 
   mysql57 = callPackage ../servers/sql/mysql/5.7.x.nix {
     inherit (darwin) cctools developer_cmds;
