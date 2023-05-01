From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libosmo-netif: init at 1.3.0
Date: Mon, 01 May 2023 21:38:27 +0000
Message-ID: <229369.patch.44de9e2412a6@nixpkgs.nixlore.dev>
In-Reply-To: <229369@nixpkgs.nixlore.dev>
References: <229369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229369/commits/44de9e2412a68815754a4d8598f48ae60f815437
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libosmo-netif/default.nix       | 37 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/libraries/libosmo-netif/default.nix

diff --git a/pkgs/development/libraries/libosmo-netif/default.nix b/pkgs/development/libraries/libosmo-netif/default.nix
new file mode 100644
index 000000000000..8b1fd40d8dad
--- /dev/null
+++ b/pkgs/development/libraries/libosmo-netif/default.nix
@@ -0,0 +1,37 @@
+{ lib, stdenv, fetchgit, autoreconfHook, pkg-config
+, libosmocore, lksctp-tools
+}:
+
+
+stdenv.mkDerivation rec {
+  pname = "libosmo-netif";
+  version = "1.3.0";
+
+  src = fetchgit {
+    url = "https://gitea.osmocom.org/osmocom/libosmo-netif";
+    rev = version;
+    sha256 = "sha256-PhGi/6JVO8tXxzfGwEKUB/GdrgCJkqROo26TPU+O9Sg=";
+  };
+
+  postPatch = ''
+    echo "${version}" > .tarball-version
+  '';
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    libosmocore
+    lksctp-tools
+  ];
+
+  meta = with lib; {
+    description = "Higher-layer GSM cellular communications protocol implementation";
+    homepage = "https://gitea.osmocom.org/osmocom/libosmo-netif";
+    maintainers = [ maintainers.markuskowa ];
+    platforms = platforms.linux;
+    license = licenses.agpl3Only;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9a9ef83745a0..94a543aeb965 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22107,6 +22107,8 @@ with pkgs;
 
   libosmo-abis = callPackage ../development/libraries/libosmo-abis { };
 
+  libosmo-netif = callPackage ../development/libraries/libosmo-netif { };
+
   libosmscout = libsForQt5.callPackage ../development/libraries/libosmscout { };
 
   libotr = callPackage ../development/libraries/libotr { };
