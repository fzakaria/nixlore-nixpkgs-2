From: "nyanotech" <nyanotechnology@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.certifi: allow not overriding ca bundle
Date: Fri, 16 Jun 2023 13:10:57 +0000
Message-ID: <238091.patch.5af1b15db737@nixpkgs.nixlore.dev>
In-Reply-To: <238091@nixpkgs.nixlore.dev>
References: <238091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238091/commits/5af1b15db737a61e47b3b52c874e822666eece31
X-GitHub-Login: nyanotech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We replace certifi's CA bundle with the system-wide bundle, however, the system-wide bundle includes the openssl-specific BEGIN TRUSTED CERTIFICATE cert format, while the bundle that ships with certifi contains only the BEGIN CERTIFICATE cert format.

This breaks some things that expect to see only the latter format, so I'm adding the ability to not override the CA bundle.
---
 pkgs/development/python-modules/certifi/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/certifi/default.nix b/pkgs/development/python-modules/certifi/default.nix
index 93c3ac801a57..970bdf291879 100644
--- a/pkgs/development/python-modules/certifi/default.nix
+++ b/pkgs/development/python-modules/certifi/default.nix
@@ -4,6 +4,7 @@
 , pythonOlder
 , fetchFromGitHub
 , pytestCheckHook
+, overrideCerts ? true
 }:
 
 buildPythonPackage rec {
@@ -19,16 +20,16 @@ buildPythonPackage rec {
     hash = "sha256-r6TJ6YGL0cygz+F6g6wiqBfBa/QKhynZ92C6lHTZ2rI=";
   };
 
-  patches = [
+  patches = if overrideCerts then [
     # Add support for NIX_SSL_CERT_FILE
     ./env.patch
-  ];
+  ] else [];
 
-  postPatch = ''
+  postPatch = if overrideCerts then ''
     # Use our system-wide ca-bundle instead of the bundled one
     rm -v "certifi/cacert.pem"
     ln -snvf "${cacert}/etc/ssl/certs/ca-bundle.crt" "certifi/cacert.pem"
-  '';
+  '' else "";
 
   propagatedNativeBuildInputs = [
     # propagate cacerts setup-hook to set up `NIX_SSL_CERT_FILE`
