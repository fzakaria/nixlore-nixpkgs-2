From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] firefox: don't set BUILD_OFFICIAL
Date: Mon, 21 Mar 2022 19:48:45 +0000
Message-ID: <165161.patch.e921e84e9d84@nixpkgs.nixlore.dev>
In-Reply-To: <165161@nixpkgs.nixlore.dev>
References: <165161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165161/commits/e921e84e9d8447ce5fa814a265edf91876b09630
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was removed in 2009 in favor of MOZILLA_OFFICIAL

mozbz#435923
---
 pkgs/applications/networking/browsers/firefox/common.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
index 4a3172b6f594..1147e22241e5 100644
--- a/pkgs/applications/networking/browsers/firefox/common.nix
+++ b/pkgs/applications/networking/browsers/firefox/common.nix
@@ -248,7 +248,6 @@ buildStdenv.mkDerivation ({
     unset AS
   '' + (lib.optionalString enableOfficialBranding ''
     export MOZILLA_OFFICIAL=1
-    export BUILD_OFFICIAL=1
   '');
 
   configureFlags = [
