From: "Poscat" <poscat@mail.poscat.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] dcc: init at 2.3.168
Date: Fri, 15 Oct 2021 05:21:00 +0000
Message-ID: <141711.patch.33c79b370b51@nixpkgs.nixlore.dev>
In-Reply-To: <141711@nixpkgs.nixlore.dev>
References: <141711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141711/commits/33c79b370b518d76e3f4652bef5751e90b90798b
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mail/dcc/default.nix | 42 +++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  2 ++
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/servers/mail/dcc/default.nix

diff --git a/pkgs/servers/mail/dcc/default.nix b/pkgs/servers/mail/dcc/default.nix
new file mode 100644
index 000000000000..a53f2700934b
--- /dev/null
+++ b/pkgs/servers/mail/dcc/default.nix
@@ -0,0 +1,42 @@
+{ stdenv, lib, fetchurl }:
+
+stdenv.mkDerivation rec {
+  pname = "dcc";
+  version = "2.3.168";
+
+  src = fetchurl {
+    url = "https://www.dcc-servers.net/dcc/source/old/${pname}-${version}.tar.Z";
+    sha256 = "sha256-P8kyMls2pGqTJYvapIPQDuOoJr6h0A3gT26Ez76mO8I=";
+  };
+
+  dontAddPrefix = true;
+  setOutputFlags = false;
+
+  configureFlags = [
+    "--disable-sys-inst"
+    "--with-installroot=${placeholder "out"}"
+    "--bindir=/bin"
+    "--mandir=/share/man"
+    "--homedir=/share/${pname}"
+    "--libexecdir=/libexec"
+  ];
+
+  outputs = [ "out" "data" ];
+
+  postInstall = ''
+    mv $out/share/* $data/
+    rmdir $out/share
+  '';
+
+  installFlags = [
+    "DESTDIR=${placeholder "out"}"
+  ];
+
+  meta = with lib; {
+    description = "Distributed Checksum Clearinghouses";
+    homepage = "https://www.dcc-servers.net/dcc/";
+    license = licenses.free;
+    maintainers = with maintainers; [ poscat ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3eede79b3bb5..9a0b08fee04c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -383,6 +383,8 @@ with pkgs;
 
   nix-prefetch-docker = callPackage ../build-support/docker/nix-prefetch-docker.nix { };
 
+  dcc = callPackage ../servers/mail/dcc { };
+
   docker-compose = python3Packages.callPackage ../applications/virtualization/docker-compose {};
 
   docker-ls = callPackage ../tools/misc/docker-ls { };
