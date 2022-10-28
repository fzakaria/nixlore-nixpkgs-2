From: "Rick van Schijndel" <rol3517@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] cups: support prefixed pkg-config
Date: Fri, 28 Oct 2022 09:06:09 +0000
Message-ID: <198236.patch.ae33e7cf40ba@nixpkgs.nixlore.dev>
In-Reply-To: <198236@nixpkgs.nixlore.dev>
References: <198236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198236/commits/ae33e7cf40bacdaf201f45e7101a0ae1fb46f856
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise configure fails with the following error:
- configure: error: Need pkg-config to enable libusb support.
---
 pkgs/misc/cups/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/misc/cups/default.nix b/pkgs/misc/cups/default.nix
index c30833937be8..89a04bacd770 100644
--- a/pkgs/misc/cups/default.nix
+++ b/pkgs/misc/cups/default.nix
@@ -70,6 +70,7 @@ stdenv.mkDerivation rec {
 
   propagatedBuildInputs = [ gmp ];
 
+  configurePlatforms = [ "build" "host" ];
   configureFlags = [
     "--localstatedir=/var"
     "--sysconfdir=/etc"
