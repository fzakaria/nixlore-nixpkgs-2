From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keydb: init at 6.3.1
Date: Mon, 19 Sep 2022 21:47:46 +0000
Message-ID: <191973.patch.c5ee4613f6ec@nixpkgs.nixlore.dev>
In-Reply-To: <191973@nixpkgs.nixlore.dev>
References: <191973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191973/commits/c5ee4613f6ecdd0be97f8f88c31d21987491577f
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/keydb/default.nix | 60 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  4 ++
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/servers/nosql/keydb/default.nix

diff --git a/pkgs/servers/nosql/keydb/default.nix b/pkgs/servers/nosql/keydb/default.nix
new file mode 100644
index 000000000000..44991635a8e2
--- /dev/null
+++ b/pkgs/servers/nosql/keydb/default.nix
@@ -0,0 +1,60 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, libuuid, curl
+, openssl
+, pkg-config
+, systemd
+}:
+
+stdenv.mkDerivation rec {
+  pname = "keydb";
+  version = "6.3.1";
+
+  src = fetchFromGitHub {
+    owner = "snapchat";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-00Dx6GRAXVpJUXhu4kjsVCEsoN615vhGvc7+gViERqI=";
+  };
+
+  postPatch = ''
+    substituteInPlace deps/lua/src/Makefile \
+      --replace "ar rcu" "${stdenv.cc.targetPrefix}ar rcu"
+    substituteInPlace src/Makefile \
+      --replace "as --64 -g" "${stdenv.cc.targetPrefix}as --64 -g"
+  '';
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+  buildInputs = [
+    (curl.override { inherit openssl; })
+    libuuid
+    systemd
+    openssl
+  ];
+
+  makeFlags = [
+    "PREFIX=${placeholder "out"}"
+    "USE_SYSTEMD=yes"
+    "BUILD_TLS=yes"
+    "AR=${stdenv.cc.targetPrefix}ar"
+    "RANLIB=${stdenv.cc.targetPrefix}ranlib"
+    "USEASM=${if stdenv.isx86_64 then "true" else "false"}"
+  ] ++ lib.optionals (!stdenv.isx86_64) [
+    "MALLOC=libc"
+  ];
+
+  enableParallelBuilding = true;
+
+  hardeningEnable = [ "pie" ];
+
+  meta = with lib; {
+    homepage = "https://keydb.dev";
+    description = "A Multithreaded Fork of Redis";
+    license = licenses.bsd3;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ ajs124 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c07dc208d932..07cd9758a99b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23672,6 +23672,10 @@ with pkgs;
 
   keycloak = callPackage ../servers/keycloak { };
 
+  keydb = callPackage ../servers/nosql/keydb {
+    openssl = openssl_1_1;
+  };
+
   knot-dns = callPackage ../servers/dns/knot-dns { };
   knot-resolver = callPackage ../servers/dns/knot-resolver {
     systemd = systemdMinimal; # in closure already anyway
