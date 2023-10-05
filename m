From: "linsui" <linsui555@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchurl: use certificate from NIX_SSL_CERT_FILE
Date: Thu, 05 Oct 2023 13:21:31 +0000
Message-ID: <259179.patch.7210daf05a7c@nixpkgs.nixlore.dev>
In-Reply-To: <259179@nixpkgs.nixlore.dev>
References: <259179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259179/commits/7210daf05a7c314f7a2a056faf3aec6799771c19
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update pkgs/build-support/fetchurl/builder.sh

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/build-support/fetchurl/builder.sh  | 4 +++-
 pkgs/build-support/fetchurl/default.nix | 3 +++
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchurl/builder.sh b/pkgs/build-support/fetchurl/builder.sh
index a82728ef1025..137b962550a5 100644
--- a/pkgs/build-support/fetchurl/builder.sh
+++ b/pkgs/build-support/fetchurl/builder.sh
@@ -19,7 +19,9 @@ curl=(
     --user-agent "curl/$curlVersion Nixpkgs/$nixpkgsVersion"
 )
 
-if ! [ -f "$SSL_CERT_FILE" ]; then
+if [ -n "$NIX_SSL_CERT_FILE" ]; then
+    curl+=(--cacert $NIX_SSL_CERT_FILE)
+elif ! [ -f "$SSL_CERT_FILE" ]; then
     curl+=(--insecure)
 fi
 
diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
index a9c2c7c46d14..74e878a12c90 100644
--- a/pkgs/build-support/fetchurl/default.nix
+++ b/pkgs/build-support/fetchurl/default.nix
@@ -34,6 +34,9 @@ let
     # This variable allows overriding the timeout for connecting to
     # the hashed mirrors.
     "NIX_CONNECT_TIMEOUT"
+
+    # This variable allows using custom certificates
+    "NIX_SSL_CERT_FILE"
   ] ++ (map (site: "NIX_MIRRORS_${site}") sites);
 
 in
