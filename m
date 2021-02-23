From: "heroku-miraheze" <61781343+heroku-miraheze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] Delete trafficserver.nix
Date: Tue, 23 Feb 2021 13:24:44 +0000
Message-ID: <114116.patch.a40020ff6e78@nixpkgs.nixlore.dev>
In-Reply-To: <114116@nixpkgs.nixlore.dev>
References: <114116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114116/commits/a40020ff6e78637e9e72dca05eb06e36084b8bae
X-GitHub-Login: heroku-miraheze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/trafficserver.nix | 44 ----------------------------------
 1 file changed, 44 deletions(-)
 delete mode 100644 pkgs/servers/trafficserver.nix

diff --git a/pkgs/servers/trafficserver.nix b/pkgs/servers/trafficserver.nix
deleted file mode 100644
index a9c41040ad5b..000000000000
--- a/pkgs/servers/trafficserver.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{ stdenv, lib, fetchFromGitHub, autoreconfHook, perl, openssl, pcre, zlib }:
-
-stdenv.mkDerivation rec {
-  pname = "trafficserver";
-  version = "9.0.0";
-
-  src = fetchFromGitHub {
-    owner = "apache";
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-PmfgZGs0A5A21UpShPsBpzZULZPJYnbyeJLNuPgmeh8=";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    perl
-    openssl.dev
-    pcre.dev
-    zlib.dev
-  ];
-
-  configureFlags = [
-    "--with-openssl=${openssl.dev}"
-    "--with-pcre=${pcre.dev}"
-    "--with-experimental-plugins"
-  ];
-
-  meta = with lib; {
-    homepage = "https://trafficserver.apache.org";
-    # Refers to a non-existant 10.0 and isn't very changelog-ie
-    # changelog = "https://docs.trafficserver.apache.org/en/latest/release-notes/index.en.html";
-    # Should exist according to previous releases (8 & 7) but hasn't been commited
-    # changelog = "https://github.com/apache/trafficserver/blob/${version}/CHANGELOG-${version}";
-    description = "A fast, scalable and extensible HTTP/1.1 and HTTP/2 compliant caching proxy server";
-    longDescription = ''
-      Traffic Server is a high-performance building block for cloud services.
-      It's more than just a caching proxy server; it also has support for
-      plugins to build large scale web applications.
-    '';
-    license = licenses.asl20;
-    maintainers = with maintainers; [ joaquinito2051 ];
-    platforms = platforms.all;
-  };
-}
