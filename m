From: "linsui" <linsui555@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ipfire-location-database: init at 2023-06-03
Date: Sat, 03 Jun 2023 11:31:35 +0000
Message-ID: <235746.patch.79d8f63aa70a@nixpkgs.nixlore.dev>
In-Reply-To: <235746@nixpkgs.nixlore.dev>
References: <235746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235746/commits/79d8f63aa70a789bdaf9af3f4416c5b87a3a14d6
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ipfire-location-database/csv-convertor.py | 21 +++++++
 .../misc/ipfire-location-database/default.nix | 56 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 79 insertions(+)
 create mode 100644 pkgs/data/misc/ipfire-location-database/csv-convertor.py
 create mode 100644 pkgs/data/misc/ipfire-location-database/default.nix

diff --git a/pkgs/data/misc/ipfire-location-database/csv-convertor.py b/pkgs/data/misc/ipfire-location-database/csv-convertor.py
new file mode 100644
index 000000000000..1276c9b45527
--- /dev/null
+++ b/pkgs/data/misc/ipfire-location-database/csv-convertor.py
@@ -0,0 +1,21 @@
+import ipaddress
+import sys
+
+infs = sys.argv[1:-1]
+outf = sys.argv[-1]
+
+
+def int2ip(ip):
+    return str(ipaddress.ip_address(int(ip)))
+
+
+with open(outf, "w") as out:
+    out.write("start_ip,end_ip,country\n")
+
+    for inf in infs:
+        with open(inf) as i:
+            while line := i.readline():
+                if line.startswith("#"):
+                    continue
+                start_ip, end_ip, country = line.split(",")
+                out.write(f"{int2ip(start_ip)},{int2ip(end_ip)},{country}")
diff --git a/pkgs/data/misc/ipfire-location-database/default.nix b/pkgs/data/misc/ipfire-location-database/default.nix
new file mode 100644
index 000000000000..9ff2b39f5c99
--- /dev/null
+++ b/pkgs/data/misc/ipfire-location-database/default.nix
@@ -0,0 +1,56 @@
+{ lib
+, stdenvNoCC
+, fetchurl
+, geoip-db-tool
+, mmdbctl
+, python3
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "ipfire-location-database";
+  version = "2023-06-03";
+
+  src = fetchurl {
+    url = "https://git.ipfire.org/?p=location/location-database.git;a=blob_plain;f=database.txt;hb=ebaec2fbbbe7907a0a618f1548ca96ca7264741f";
+    hash = "sha256-NAhxcXPu4GAgO3x62trtyKKAjD3ITGXOePx8fnwHUkc=";
+  };
+
+  dontUnpack = true;
+
+  nativeBuildInputs = [
+    geoip-db-tool
+    mmdbctl
+    python3
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    geoip-db-tool -i $src
+    python3 ${./csv-convertor.py} geoip geoip.csv
+    sed -n '/^#/!p' geoip6 >> geoip.csv
+    mmdbctl import -c geoip.csv geoip.mmdb
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 geoip $out/share/tor/geoip
+    install -Dm644 geoip6 $out/share/tor/geoip6
+    install -Dm644 geoip.csv $out/share/ipfire/geoip.csv
+    install -Dm644 geoip.mmdb $out/share/ipfire/geoip.mmdb
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "IPFire Location database";
+    homepage = "https://location.ipfire.org/";
+    license = with licenses; [ cc-by-sa-40 ];
+    maintainers = with maintainers; [ linsui ];
+    platforms = platforms.all;
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 395762bbb37f..dac87697b314 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8835,6 +8835,8 @@ with pkgs;
 
   ipfetch = callPackage ../tools/networking/ipfetch { };
 
+  ipfire-location-database = callPackage ../data/misc/ipfire-location-database { };
+
   ipfs-cluster = callPackage ../applications/networking/ipfs-cluster { };
 
   ipfs-upload-client = callPackage ../applications/networking/ipfs-upload-client { };
