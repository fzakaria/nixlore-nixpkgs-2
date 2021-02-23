From: "heroku-miraheze" <61781343+heroku-miraheze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] Create default.nix
Date: Tue, 23 Feb 2021 13:24:45 +0000
Message-ID: <114116.patch.31344dd40bbe@nixpkgs.nixlore.dev>
In-Reply-To: <114116@nixpkgs.nixlore.dev>
References: <114116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114116/commits/31344dd40bbefeb519cedac79e8a0616d33f98e4
X-GitHub-Login: heroku-miraheze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/trafficserver/default.nix | 44 ++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/servers/trafficserver/default.nix

diff --git a/pkgs/servers/trafficserver/default.nix b/pkgs/servers/trafficserver/default.nix
new file mode 100644
index 000000000000..a9c41040ad5b
--- /dev/null
+++ b/pkgs/servers/trafficserver/default.nix
@@ -0,0 +1,44 @@
+{ stdenv, lib, fetchFromGitHub, autoreconfHook, perl, openssl, pcre, zlib }:
+
+stdenv.mkDerivation rec {
+  pname = "trafficserver";
+  version = "9.0.0";
+
+  src = fetchFromGitHub {
+    owner = "apache";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-PmfgZGs0A5A21UpShPsBpzZULZPJYnbyeJLNuPgmeh8=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    perl
+    openssl.dev
+    pcre.dev
+    zlib.dev
+  ];
+
+  configureFlags = [
+    "--with-openssl=${openssl.dev}"
+    "--with-pcre=${pcre.dev}"
+    "--with-experimental-plugins"
+  ];
+
+  meta = with lib; {
+    homepage = "https://trafficserver.apache.org";
+    # Refers to a non-existant 10.0 and isn't very changelog-ie
+    # changelog = "https://docs.trafficserver.apache.org/en/latest/release-notes/index.en.html";
+    # Should exist according to previous releases (8 & 7) but hasn't been commited
+    # changelog = "https://github.com/apache/trafficserver/blob/${version}/CHANGELOG-${version}";
+    description = "A fast, scalable and extensible HTTP/1.1 and HTTP/2 compliant caching proxy server";
+    longDescription = ''
+      Traffic Server is a high-performance building block for cloud services.
+      It's more than just a caching proxy server; it also has support for
+      plugins to build large scale web applications.
+    '';
+    license = licenses.asl20;
+    maintainers = with maintainers; [ joaquinito2051 ];
+    platforms = platforms.all;
+  };
+}
