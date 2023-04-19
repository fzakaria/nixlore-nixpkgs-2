From: "Janik H" <janik@aq0.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/17] osmo-ggsn: init at 1.10.1
Date: Wed, 19 Apr 2023 20:24:47 +0000
Message-ID: <227131.patch.1a4160212a14@nixpkgs.nixlore.dev>
In-Reply-To: <227131@nixpkgs.nixlore.dev>
References: <227131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227131/commits/1a4160212a149d7996047de99b8b891d024b6566
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/osmocom/osmo-ggsn/default.nix | 47 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/servers/osmocom/osmo-ggsn/default.nix

diff --git a/pkgs/servers/osmocom/osmo-ggsn/default.nix b/pkgs/servers/osmocom/osmo-ggsn/default.nix
new file mode 100644
index 000000000000..d65dad1dbb00
--- /dev/null
+++ b/pkgs/servers/osmocom/osmo-ggsn/default.nix
@@ -0,0 +1,47 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, autoreconfHook
+, pkg-config
+, libosmocore
+}:
+
+let
+  inherit (stdenv) isLinux;
+in
+
+stdenv.mkDerivation rec {
+  pname = "osmo-ggsn";
+  version = "1.10.1";
+
+  src = fetchFromGitHub {
+    owner = "osmocom";
+    repo = "osmo-ggsn";
+    rev = "${version}";
+    hash = "sha256-j7Szh6lDZY9ji9VAdE3D73R/WBPDo85nVB8hr4HzO7M=";
+  };
+
+  postPatch = ''
+    echo "${version}" > .tarball-version
+  '';
+
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    libosmocore
+  ];
+
+  enableParallelBuilding = true;
+
+  meta = {
+    description = "Osmocom Gateway GPRS Support Node (GGSN), successor of OpenGGSN";
+    homepage = "https://osmocom.org/projects/openggsn";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ janik ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4d177d9acff9..77f7854d1017 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32860,6 +32860,8 @@ with pkgs;
 
   osmo-bsc = callPackage ../servers/osmocom/osmo-bsc { };
 
+  osmo-ggsn = callPackage ../servers/osmocom/osmo-ggsn { };
+
   osmo-hlr = callPackage ../servers/osmocom/osmo-hlr { };
 
   osmo-hnbgw = callPackage ../servers/osmocom/osmo-hnbgw { };
