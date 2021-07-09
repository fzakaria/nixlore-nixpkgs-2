From: "Eli Flanagan" <eli@typedspace.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] begin packaging mod_tls
Date: Fri, 09 Jul 2021 19:45:26 +0000
Message-ID: <129788.patch.4cd4c8c2e28f@nixpkgs.nixlore.dev>
In-Reply-To: <129788@nixpkgs.nixlore.dev>
References: <129788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129788/commits/4cd4c8c2e28fcd6bd01bc2043cef1094742e344d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mod_tls` brings memory-safety to the apache httpd's TLS stack.

This PR brings it to nixpkgs!

I need to workout local testing and follow the guide further in
mod_tls's compiling documentation.

See [my discourse post for learning
notes](https://discourse.nixos.org/t/nix-packaging-basics/14001)

Close #129787.
---
 .../http/apache-modules/mod_tls/default.nix   | 32 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ++-
 2 files changed, 35 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/servers/http/apache-modules/mod_tls/default.nix

diff --git a/pkgs/servers/http/apache-modules/mod_tls/default.nix b/pkgs/servers/http/apache-modules/mod_tls/default.nix
new file mode 100644
index 000000000000..021befaa5acb
--- /dev/null
+++ b/pkgs/servers/http/apache-modules/mod_tls/default.nix
@@ -0,0 +1,32 @@
+{ lib, stdenv, apacheHttpd, autoconf, automake, apr, aprutil, fetchFromGitHub, autoreconfHook }:
+stdenv.mkDerivation rec {
+  pname = "mod_tls";
+  version = "0.8.1";
+  src = fetchFromGitHub {
+    owner = "abetterinternet";
+    repo = "mod_tls";
+    rev = "v${version}";
+    sha256 = "0ficp42kqm474mxgla03yq5nhsy4hw824v9708g0bpgvm7zd2sfx";
+  };
+
+  nativeBuildInputs = [ autoreconfHook ];
+  buildInputs = [ apacheHttpd apr aprutil autoconf automake ];
+
+  configureFlags = [
+    "--with-apxs=${apacheHttpd.dev}/bin/apxs"
+  ];
+
+  installPhase = ''
+    mkdir -p $out/modules
+    mv $out${apacheHttpd}/* $out
+    rm -rf $out/nix
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/abetterinternet/mod_tls";
+    description = "Bringing rustls into the Apache server.";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ efx ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9c035ff6702d..dd8bcef88608 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19217,7 +19217,7 @@ in
 
     mod_dnssd = callPackage ../servers/http/apache-modules/mod_dnssd { };
 
-    mod_evasive = throw "mod_evasive is not supported on Apache httpd 2.4";
+    # mod_evasive = throw "mod_evasive is not supported on Apache httpd 2.4";
 
     mod_perl = callPackage ../servers/http/apache-modules/mod_perl { };
 
@@ -19227,6 +19227,8 @@ in
 
     mod_tile = callPackage ../servers/http/apache-modules/mod_tile { };
 
+    mod_tls = callPackage ../servers/http/apache-modules/mod_tls { };
+
     mod_wsgi  = self.mod_wsgi2;
     mod_wsgi2 = callPackage ../servers/http/apache-modules/mod_wsgi { python = python2; ncurses = null; };
     mod_wsgi3 = callPackage ../servers/http/apache-modules/mod_wsgi { python = python3; };
