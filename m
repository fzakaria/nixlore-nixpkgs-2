From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libosmo-abis: init at 1.4.0
Date: Mon, 01 May 2023 21:38:26 +0000
Message-ID: <229369.patch.a5c7cc63d12a@nixpkgs.nixlore.dev>
In-Reply-To: <229369@nixpkgs.nixlore.dev>
References: <229369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229369/commits/a5c7cc63d12a043a2b76dde790ac78bc7454fb81
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libosmo-abis/default.nix        | 39 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/libraries/libosmo-abis/default.nix

diff --git a/pkgs/development/libraries/libosmo-abis/default.nix b/pkgs/development/libraries/libosmo-abis/default.nix
new file mode 100644
index 000000000000..ee8b3c926614
--- /dev/null
+++ b/pkgs/development/libraries/libosmo-abis/default.nix
@@ -0,0 +1,39 @@
+{ lib, stdenv, fetchgit, autoreconfHook, pkg-config
+, libosmocore, ortp, bctoolbox
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libosmo-abis";
+  version = "1.4.0";
+
+  src = fetchgit {
+    url = "https://gitea.osmocom.org/osmocom/libosmo-abis";
+    rev = version;
+    sha256 = "sha256-RKJis0Ur3Y0LximNQl+hm6GENg8t2E1S++2c+63D2pQ=";
+  };
+
+  postPatch = ''
+    echo "${version}" > .tarball-version
+  '';
+
+  configureFlags = [ "--disable-dahdi" ];
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    libosmocore
+    ortp
+    bctoolbox
+  ];
+
+  meta = with lib; {
+    description = "GSM A-bis interface library";
+    homepage = "https://osmocom.org/projects/libosmo-abis";
+    maintainers = [ maintainers.markuskowa ];
+    platforms = platforms.linux;
+    license = licenses.agpl3Only;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6bb783b3584a..9a9ef83745a0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22105,6 +22105,8 @@ with pkgs;
 
   libosmocore = callPackage ../applications/misc/libosmocore { };
 
+  libosmo-abis = callPackage ../development/libraries/libosmo-abis { };
+
   libosmscout = libsForQt5.callPackage ../development/libraries/libosmscout { };
 
   libotr = callPackage ../development/libraries/libotr { };
