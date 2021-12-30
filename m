From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] chore(datafusion): disable directory deletion s3fs test
Date: Thu, 30 Dec 2021 17:59:45 +0000
Message-ID: <152763.patch.7ea049a8f33b@nixpkgs.nixlore.dev>
In-Reply-To: <152763@nixpkgs.nixlore.dev>
References: <152763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152763/commits/7ea049a8f33bd5dbfb25d79118ffcae7fbbf44fe
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/arrow-cpp/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
index 1963b82e11a8..c60fb5d45c3f 100644
--- a/pkgs/development/libraries/arrow-cpp/default.nix
+++ b/pkgs/development/libraries/arrow-cpp/default.nix
@@ -208,11 +208,6 @@ stdenv.mkDerivation rec {
     in
     lib.optionalString doInstallCheck "-${builtins.concatStringsSep ":" filteredTests}";
 
-  preInstallCheck = ''
-    export HOME
-    HOME="$(mktemp -d)"
-  '';
-
   installCheckInputs = [ perl which ] ++ lib.optional enableS3 minio;
   installCheckPhase =
     let
