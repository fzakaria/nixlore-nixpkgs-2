From: "heroku-miraheze" <61781343+heroku-miraheze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add Traffic Server
Date: Tue, 23 Feb 2021 09:36:00 +0000
Message-ID: <114090.patch.c24218cdeb97@nixpkgs.nixlore.dev>
In-Reply-To: <114090@nixpkgs.nixlore.dev>
References: <114090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114090/commits/c24218cdeb9744c3db8e6f4d8ced1b44d3ef712f
X-GitHub-Login: heroku-miraheze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/trafficserver/default.nix | 41 ++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/servers/trafficserver/default.nix

diff --git a/pkgs/servers/trafficserver/default.nix b/pkgs/servers/trafficserver/default.nix
new file mode 100644
index 000000000000..691a09a57fc1
--- /dev/null
+++ b/pkgs/servers/trafficserver/default.nix
@@ -0,0 +1,41 @@
+{ pcre, openssl, tcl, expat, perl, hwloc, unwind, libcurl, curses }:
+
+stdenv.mkDerivation rec {
+  version = "9.0.0";
+  pname = "trafficserver";
+
+  # not using fetchFromGitHub as the git repo relies on submodules that are included in the tar file
+  src = fetchurl {
+    url = "https://www.apache.org/dyn/closer.cgi/trafficserver/trafficserver-${version}.tar.bz2";
+    sha256 = "sha256-1cffdff67711828df21d942ceff8acc798cdc50f5de1a7158edb5037fd4c6945";
+  };
+
+  nativeBuildInputs = [
+    gcc
+    make
+    binutils
+  ];
+
+configureFlags = [
+    "--with-experimental-plugins"
+];
+
+  enableParallelBuilding = true;
+
+  stripDebugList = [ "lib" "modules" "bin" ];
+
+  postInstall = ''
+    make install
+    mv $out /
+  '';
+
+  meta = with lib; {
+    description = "Traffic Server";
+    homepage = "https://trafficserver.apache.org";
+    license = with licenses; [ asl20 gpl2Only ];
+    maintainers = with maintainers; [
+      joaquinito2051
+    ];
+    platforms = platforms.all;
+  };
+}
