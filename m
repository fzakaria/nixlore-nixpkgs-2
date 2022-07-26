From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchnextcloudapp: name -> pname
Date: Tue, 26 Jul 2022 09:01:12 +0000
Message-ID: <182940.patch.0ce971e5d24c@nixpkgs.nixlore.dev>
In-Reply-To: <182940@nixpkgs.nixlore.dev>
References: <182940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182940/commits/0ce971e5d24c82fe2c95395ee9b1ae5bc14dbb5f
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this way name and the storepath contain the version, which can be useful
sometimes
---
 pkgs/build-support/fetchnextcloudapp/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchnextcloudapp/default.nix b/pkgs/build-support/fetchnextcloudapp/default.nix
index 094228ad3aab..1997c80c8a15 100644
--- a/pkgs/build-support/fetchnextcloudapp/default.nix
+++ b/pkgs/build-support/fetchnextcloudapp/default.nix
@@ -6,7 +6,7 @@
 , patches ? [ ]
 }:
 stdenv.mkDerivation {
-  name = "nc-app-${name}";
+  pname = "nc-app-${name}";
   inherit version patches;
 
   src = fetchurl {
