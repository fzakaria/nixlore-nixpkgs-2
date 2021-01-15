From: "Astro" <astro@spaceboyz.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ngadmin: init at unstable-2017-11-17
Date: Fri, 15 Jan 2021 19:57:53 +0000
Message-ID: <109472.patch.910b4128f089@nixpkgs.nixlore.dev>
In-Reply-To: <109472@nixpkgs.nixlore.dev>
References: <109472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109472/commits/910b4128f0891c2fd81630516e6fd638434e5b2c
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/ngadmin/default.nix            | 22 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/applications/networking/ngadmin/default.nix

diff --git a/pkgs/applications/networking/ngadmin/default.nix b/pkgs/applications/networking/ngadmin/default.nix
new file mode 100644
index 000000000000..718a0970c86b
--- /dev/null
+++ b/pkgs/applications/networking/ngadmin/default.nix
@@ -0,0 +1,22 @@
+{ stdenv, lib, fetchgit, autoreconfHook, readline }:
+
+stdenv.mkDerivation {
+  pname = "ngadmin";
+  version = "unstable-2017-11-17";
+
+  src = fetchgit {
+    url = "https://git.netgeek.ovh/c/ngadmin.git";
+    rev = "95240c567b5c40129d733cbd76911ba7574e4998";
+    sha256 = "052ss82fs8cxk3dqdwlh3r8q9gsm36in2lxdgwj9sljdgwg75c34";
+  };
+
+  nativeBuildInputs = [ autoreconfHook readline ];
+  enableParallelBuild = true;
+
+  meta = with lib; {
+    description = "Netgear switch (NSDP) administration tool";
+    homepage = "https://www.netgeek.ovh/wiki/projets:ngadmin";
+    license = licenses.gpl2Only;
+    maintainers = [ maintainers.astro ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 767bbef852e0..0fabdff4f250 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2542,6 +2542,8 @@ in
 
   nextdns = callPackage ../applications/networking/nextdns { };
 
+  ngadmin = callPackage ../applications/networking/ngadmin { };
+
   nfdump = callPackage ../tools/networking/nfdump { };
 
   nfstrace = callPackage ../tools/networking/nfstrace { };
