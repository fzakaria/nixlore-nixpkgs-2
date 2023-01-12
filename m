From: "Piper McCorkle" <contact@piperswe.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slowcgi-portable: init at 6.5+git20210716.0fce043
Date: Thu, 12 Jan 2023 21:09:21 +0000
Message-ID: <210425.patch.f65b439a0c14@nixpkgs.nixlore.dev>
In-Reply-To: <210425@nixpkgs.nixlore.dev>
References: <210425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210425/commits/f65b439a0c141faa83966c40d61e3257f4c0d748
X-GitHub-Login: piperswe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/slowcgi-portable/default.nix | 31 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/servers/slowcgi-portable/default.nix

diff --git a/pkgs/servers/slowcgi-portable/default.nix b/pkgs/servers/slowcgi-portable/default.nix
new file mode 100644
index 000000000000..a927949a44db
--- /dev/null
+++ b/pkgs/servers/slowcgi-portable/default.nix
@@ -0,0 +1,31 @@
+{ stdenv, lib, fetchFromGitHub, libevent, libbsd, pkg-config }:
+stdenv.mkDerivation rec {
+  pname = "slowcgi-portable";
+  version = "6.5+git20210716.0fce043";
+
+  src = fetchFromGitHub {
+    owner = "adaugherity";
+    repo = "slowcgi-portable";
+    rev = "0fce04362f807473870a6f700ede6bcaf15818ea";
+    hash = "sha256-JYWY+J28NgEMtrobM0sSn83BpxCXFXW+UpuBK+5dSIw=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    libevent
+    libbsd
+  ];
+
+  makeFlags = "prefix=$(out) sbindir=$(out)/bin";
+
+  meta = with lib; {
+    description = "A FastCGI to CGI wrapper, ported from OpenBSD";
+    homepage = "https://github.com/adaugherity/slowcgi-portable";
+    license = licenses.isc;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ piperswe ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 48097badba56..428ae56f1a77 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11744,6 +11744,8 @@ with pkgs;
 
   slirp4netns = callPackage ../tools/networking/slirp4netns { };
 
+  slowcgi-portable = callPackage ../servers/slowcgi-portable { };
+
   slowlorust = callPackage ../tools/networking/slowlorust { };
 
   slsnif = callPackage ../tools/misc/slsnif { };
