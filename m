From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] trinitycore_355, trinitycore_434, trinitycore_rolling: init at various
Date: Mon, 07 Aug 2023 18:05:31 +0000
Message-ID: <247779.patch.9c18ffcd837e@nixpkgs.nixlore.dev>
In-Reply-To: <247779@nixpkgs.nixlore.dev>
References: <247779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247779/commits/9c18ffcd837e1872c126470808aec72208589056
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This brings a TrinityCore expression tailored for any branch, e.g. it will work
out of the box for supported variants from TC but also derived works I assume.

This is upstreaming of
https://github.com/mweinelt/nur-packages/tree/master/pkgs/servers/games/trinitycore with hexa explicit permission.
---
 pkgs/servers/trinitycore/335.nix     |  8 +++
 pkgs/servers/trinitycore/434.nix     |  9 +++
 pkgs/servers/trinitycore/default.nix |  6 ++
 pkgs/servers/trinitycore/generic.nix | 85 ++++++++++++++++++++++++++++
 pkgs/servers/trinitycore/rolling.nix |  7 +++
 pkgs/servers/trinitycore/update.py   | 24 ++++++++
 pkgs/top-level/all-packages.nix      |  5 ++
 7 files changed, 144 insertions(+)
 create mode 100644 pkgs/servers/trinitycore/335.nix
 create mode 100644 pkgs/servers/trinitycore/434.nix
 create mode 100644 pkgs/servers/trinitycore/default.nix
 create mode 100644 pkgs/servers/trinitycore/generic.nix
 create mode 100644 pkgs/servers/trinitycore/rolling.nix
 create mode 100755 pkgs/servers/trinitycore/update.py

diff --git a/pkgs/servers/trinitycore/335.nix b/pkgs/servers/trinitycore/335.nix
new file mode 100644
index 000000000000..41097d64c549
--- /dev/null
+++ b/pkgs/servers/trinitycore/335.nix
@@ -0,0 +1,8 @@
+{ callPackage, ... } @ args:
+
+callPackage ./generic.nix (args // rec {
+  version = "TDB335.23061";
+  commit = "40d1f7a2e8fa54b3c9432b4432d6df968ec60cc4";
+  branch = "3.3.5";
+  hash = "sha256-gpA0/6mDjTDu3cwwqEPnmbSa2LhNPttuqXLTlzhxjro=";
+})
diff --git a/pkgs/servers/trinitycore/434.nix b/pkgs/servers/trinitycore/434.nix
new file mode 100644
index 000000000000..cbefe12680ff
--- /dev/null
+++ b/pkgs/servers/trinitycore/434.nix
@@ -0,0 +1,9 @@
+{ callPackage, ... } @ args:
+
+callPackage ./generic.nix (args // {
+  owner = "The-Cataclysm-Preservation-Project";
+  version = "TDB434.22011";
+  commit = "1a1f0b767dcbb75a526b8f8213e7360f14fa2b7d";
+  sha256 = "0286xcfbvs0bknpwkx7wn9i93r96afgv137rwww6cvhnx8lapya0";
+  broken = true; # requires openssl<3
+})
diff --git a/pkgs/servers/trinitycore/default.nix b/pkgs/servers/trinitycore/default.nix
new file mode 100644
index 000000000000..1833862a16b1
--- /dev/null
+++ b/pkgs/servers/trinitycore/default.nix
@@ -0,0 +1,6 @@
+{ lib, callPackage }:
+{
+  trinitycore_335 = callPackage ./335.nix { };
+  trinitycore_434 = callPackage ./434.nix { };
+  trinitycore_rolling = callPackage ./rolling.nix { };
+}
diff --git a/pkgs/servers/trinitycore/generic.nix b/pkgs/servers/trinitycore/generic.nix
new file mode 100644
index 000000000000..2072f25b1d3a
--- /dev/null
+++ b/pkgs/servers/trinitycore/generic.nix
@@ -0,0 +1,85 @@
+{ llvmPackages_16
+, lib
+, fetchFromGitHub
+
+# build time
+, cmake
+, git
+
+# runtime
+, boost
+, bzip2
+, icu
+, libmysqlclient
+, mariadb
+, readline
+
+# version specifics
+, version
+, owner ? "TrinityCore"
+, repo ? "TrinityCore"
+, rev ? version
+, hash
+
+# genrev
+, branch ? "master"
+, commit
+
+# patches
+, extraPatches ? []
+, broken ? false
+, ...
+}:
+
+llvmPackages_16.stdenv.mkDerivation {
+  pname = "TrinityCore";
+  inherit version;
+
+  src = fetchFromGitHub {
+    inherit owner repo rev hash;
+  };
+
+  patches = extraPatches;
+
+  postPatch = ''
+    substituteInPlace cmake/genrev.cmake \
+      --replace "set(rev_hash \"unknown\")" "set(rev_hash \"${commit}\")" \
+      --replace "set(rev_branch \"Archived\")" "set(rev_branch \"${branch}\")"
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    git
+  ];
+
+  buildInputs = [
+    boost
+    bzip2
+    icu
+    libmysqlclient
+    readline
+  ];
+
+  cmakeFlags = [
+    "-DWITHOUT_GIT=YES"
+    "-DMYSQL_HOME=${libmysqlclient}/lib/mysql"
+    "-DMYSQL_INCLUDE_DIR=${libmysqlclient.dev}/include/mysql"
+    # Necessary for worldserver performing database manipulations
+    "-DMYSQL_EXECUTABLE=${mariadb}/bin/mysql"
+  ];
+
+  postInstall = ''
+    cp -Rv ../sql $out/sql
+  '';
+
+  passthru.updateScript = [ ./update.py branch ];
+
+  meta = with lib; {
+    description = "TrinityCore Open Source MMO Framework";
+    downloadPage = "https://github.com/TrinityCore/TrinityCore";
+    homepage = "https://www.trinitycore.org";
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ raitobezarius hexa ];
+    inherit broken;
+  };
+}
diff --git a/pkgs/servers/trinitycore/rolling.nix b/pkgs/servers/trinitycore/rolling.nix
new file mode 100644
index 000000000000..ad8abb847d9b
--- /dev/null
+++ b/pkgs/servers/trinitycore/rolling.nix
@@ -0,0 +1,7 @@
+{ callPackage, ... } @ args:
+
+callPackage ./generic.nix (args // {
+  version = "TDB1007.23041";
+  commit = "1b588502e3afddb2312514d4ac9d87a9640e7dfd";
+  sha256 = "sha256-fqDsF6owdy6FRSS8BF9Z9ShrorM0dF5ilLBF18ghtt0=";
+})
diff --git a/pkgs/servers/trinitycore/update.py b/pkgs/servers/trinitycore/update.py
new file mode 100755
index 000000000000..b6e0dc29e420
--- /dev/null
+++ b/pkgs/servers/trinitycore/update.py
@@ -0,0 +1,24 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -p nix-prefetch-git -p jq -p python3 -i python3
+from subprocess import run, PIPE
+import fileinput
+import json
+import re
+
+
+owner = "vmangos"
+repo = "core"
+
+response = run(["nix-prefetch-git", f"git://github.com/{owner}/{repo}.git"], stdout=PIPE)
+
+document = json.loads(response.stdout)
+
+rev = document["rev"]
+sha256 = document["sha256"]
+datetime = document["date"].split("T")[0]
+version = f"unstable-{date}"
+
+with fileinput.FileInput("default.nix", inplace=True) as file:
+    for line in file:
+        line = re.sub("
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 86a49cf828e1..7fcf31a3a4dd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28559,6 +28559,11 @@ with pkgs;
 
   trinity = callPackage ../os-specific/linux/trinity { };
 
+  inherit (callPackage ../servers/trinitycore { })
+    trinitycore_335
+    trinitycore_434
+    trinitycore_rolling;
+
   trino-cli = callPackage ../development/tools/database/trino-cli { };
 
   trinsic-cli = callPackage ../tools/admin/trinsic-cli {
