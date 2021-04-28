From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix depends on openssl.bin
Date: Wed, 28 Apr 2021 09:25:10 +0000
Message-ID: <120948.c828302219@nixpkgs.nixlore.dev>
In-Reply-To: <120948@nixpkgs.nixlore.dev>
References: <120948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120948#issuecomment-828302219
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should fix it (untested)
```patch
diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index 13cac47793e..8dc0c36dc00 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -153,6 +153,8 @@ let
       rmdir $out/etc/ssl/{certs,private}
     '';
 
+    propagatedBuildOutputs = [ "out" ];
+
     postFixup = lib.optionalString (!stdenv.hostPlatform.isWindows) ''
       # Check to make sure the main output doesn't depend on perl
       if grep -r '${buildPackages.perl}' $out; then
```
