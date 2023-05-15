From: "harvidsen" <hakon.arvidsen@eviny.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Add redpanda package
Date: Mon, 15 May 2023 13:15:27 +0000
Message-ID: <232042.patch.440b08f139e1@nixpkgs.nixlore.dev>
In-Reply-To: <232042@nixpkgs.nixlore.dev>
References: <232042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232042/commits/440b08f139e106ccd7b5ff4a21f3abcbfc7ae44c
X-GitHub-Login: harvidsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Binaries required to run redpanda server. I assume this is the
same as redpanda-rpk.server package.
---
 pkgs/servers/redpanda/default.nix | 47 +++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  2 ++
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/servers/redpanda/default.nix

diff --git a/pkgs/servers/redpanda/default.nix b/pkgs/servers/redpanda/default.nix
new file mode 100644
index 000000000000..c0671b7157d7
--- /dev/null
+++ b/pkgs/servers/redpanda/default.nix
@@ -0,0 +1,47 @@
+{ lib
+, stdenv
+, fetchzip
+}:
+
+let
+
+  arch = if stdenv.isAarch64 then "arm" else "amd";
+  sha256s = {
+    amd = "sha256-V96Ro1MFkTXb6WPY3/61W8Ksdb72TX/Fcfs9s+cKs4k=";
+    arm = "";  # TODO: Figure out this
+  };
+
+in stdenv.mkDerivation rec {
+  pname = "redpandabin";
+  version = "23.1.2";
+
+  src = fetchzip {  # TODO: Should we use github release instead?
+    url = "https://dl.redpanda.com/nzc4ZYQK3WRGd9sy/redpanda/raw/names/redpanda-${arch}64/versions/${version}/redpanda-${version}-${arch}64.tar.gz";
+    sha256 = sha256s.${arch};
+    stripRoot = false;
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/libexec
+    cp -R lib $out
+    cp \
+      bin/hwloc-calc-redpanda bin/hwloc-distrib-redpanda \
+      bin/iotune-redpanda bin/redpanda bin/rpk \
+      $out/bin
+    cp \
+      libexec/hwloc-calc-redpanda  libexec/hwloc-distrib-redpanda  \
+      libexec/iotune-redpanda  libexec/redpanda  libexec/rpk \
+      $out/libexec
+    cp -R RELEASE-DATE.txt $out
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    # TODO: Fill out meta
+    platforms = platforms.linux;
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8320059cc902..7b3278be858b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11709,6 +11709,8 @@ with pkgs;
 
   redmine = callPackage ../applications/version-management/redmine { };
 
+  redpanda = callPackage ../servers/redpanda { };
+
   redpanda-rpk = callPackage ../servers/redpanda-rpk { };
 
   redpanda-server = redpanda-rpk.server;
