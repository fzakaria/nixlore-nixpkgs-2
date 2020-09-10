From: "Nick Braga" <nick.braga@bookbub.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/18] add previous redis versions
Date: Thu, 10 Sep 2020 14:14:01 +0000
Message-ID: <97663.patch.ea106b24c276@nixpkgs.nixlore.dev>
In-Reply-To: <97663@nixpkgs.nixlore.dev>
References: <97663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97663/commits/ea106b24c276c5926c16e891d3af29d7556fdccb
X-GitHub-Login: kyle-bookbub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/redis/2.x.nix | 26 ++++++++++++++++++++++++++
 pkgs/servers/nosql/redis/3.x.nix | 26 ++++++++++++++++++++++++++
 pkgs/servers/nosql/redis/4.x.nix | 26 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  6 +++++-
 4 files changed, 83 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/servers/nosql/redis/2.x.nix
 create mode 100644 pkgs/servers/nosql/redis/3.x.nix
 create mode 100644 pkgs/servers/nosql/redis/4.x.nix

diff --git a/pkgs/servers/nosql/redis/2.x.nix b/pkgs/servers/nosql/redis/2.x.nix
new file mode 100644
index 000000000000..150843c25b1f
--- /dev/null
+++ b/pkgs/servers/nosql/redis/2.x.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchurl, lua }:
+
+stdenv.mkDerivation rec {
+  version = "2.8.19";
+  name = "redis-${version}";
+
+  src = fetchurl {
+    url = "http://download.redis.io/releases/${name}.tar.gz";
+    sha256 = "29bb08abfc3d392b2f0c3e7f48ec46dd09ab1023f9a5575fc2a93546f4ca5145";
+  };
+
+  buildInputs = [ lua ];
+  makeFlags = "PREFIX=$(out)";
+
+  enableParallelBuilding = true;
+
+  doCheck = false; # needs tcl
+
+  meta = with stdenv.lib; {
+    homepage = https://redis.io;
+    description = "An open source, advanced key-value store";
+    license = licenses.bsd3;
+    platforms = platforms.unix;
+    maintainers = [ maintainers.berdario ];
+  };
+}
diff --git a/pkgs/servers/nosql/redis/3.x.nix b/pkgs/servers/nosql/redis/3.x.nix
new file mode 100644
index 000000000000..4a42aa05da37
--- /dev/null
+++ b/pkgs/servers/nosql/redis/3.x.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchurl, lua }:
+
+stdenv.mkDerivation rec {
+  version = "3.2.9";
+  name = "redis-${version}";
+
+  src = fetchurl {
+    url = "http://download.redis.io/releases/${name}.tar.gz";
+    sha256 = "09pzb468jfps1w7bx2xpsvalj5r3q8hav7l3s10f91xjhflwzakf";
+  };
+
+  buildInputs = [ lua ];
+  makeFlags = "PREFIX=$(out)";
+
+  enableParallelBuilding = true;
+
+  doCheck = false; # needs tcl
+
+  meta = with stdenv.lib; {
+    homepage = https://redis.io;
+    description = "An open source, advanced key-value store";
+    license = licenses.bsd3;
+    platforms = platforms.unix;
+    maintainers = [ maintainers.berdario ];
+  };
+}
diff --git a/pkgs/servers/nosql/redis/4.x.nix b/pkgs/servers/nosql/redis/4.x.nix
new file mode 100644
index 000000000000..b29e18f30e7c
--- /dev/null
+++ b/pkgs/servers/nosql/redis/4.x.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchurl, lua }:
+
+stdenv.mkDerivation rec {
+  version = "4.0.11";
+  name = "redis-${version}";
+
+  src = fetchurl {
+    url = "http://download.redis.io/releases/${name}.tar.gz";
+    sha256 = "1fqvxlpaxr80iykyvpf1fia8rxh4zz8paf5nnjncsssqwwxfflzw";
+  };
+
+  buildInputs = [ lua ];
+  makeFlags = "PREFIX=$(out)";
+
+  enableParallelBuilding = true;
+
+  doCheck = false; # needs tcl
+
+  meta = with stdenv.lib; {
+    homepage = https://redis.io;
+    description = "An open source, advanced key-value store";
+    license = licenses.bsd3;
+    platforms = platforms.unix;
+    maintainers = [ maintainers.berdario ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 71773a7ae601..52bac7bb2c71 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14730,7 +14730,11 @@ in
 
   rake = callPackage ../development/tools/build-managers/rake { };
 
-  redis = callPackage ../servers/nosql/redis { };
+  redis  = callPackage ../servers/nosql/redis { };
+  redis5 = callPackage ../servers/nosql/redis { };
+  redis4 = callPackage ../servers/nosql/redis/4.x.nix { };
+  redis3 = callPackage ../servers/nosql/redis/3.x.nix { };
+  redis2 = callPackage ../servers/nosql/redis/2.x.nix { };
 
   redstore = callPackage ../servers/http/redstore { };
 
