From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] github-runner: fix eval
Date: Sat, 10 Apr 2021 11:05:32 +0000
Message-ID: <119011.patch.9e4c413dfaa4@nixpkgs.nixlore.dev>
In-Reply-To: <119011@nixpkgs.nixlore.dev>
References: <119011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119011/commits/9e4c413dfaa424c212538ca71cdf23dd39cbd50f
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/continuous-integration/github-runner/default.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/continuous-integration/github-runner/default.nix b/pkgs/development/tools/continuous-integration/github-runner/default.nix
index 27627ff35192..e453a78dec4b 100644
--- a/pkgs/development/tools/continuous-integration/github-runner/default.nix
+++ b/pkgs/development/tools/continuous-integration/github-runner/default.nix
@@ -8,7 +8,7 @@
 , git
 , glibc
 , icu
-, kerberos
+, libkrb5
 , lib
 , linkFarm
 , lttng-ust
@@ -93,7 +93,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     curl # libcurl.so.4
-    kerberos # libgssapi_krb5.so.2
+    libkrb5 # libgssapi_krb5.so.2
     lttng-ust # liblttng-ust.so.0
     stdenv.cc.cc.lib # libstdc++.so.6
     zlib # libz.so.1
