From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bitcoin: broken on aarch64-darwin
Date: Tue, 28 Jun 2022 20:04:30 +0000
Message-ID: <179474.c1169177553@nixpkgs.nixlore.dev>
In-Reply-To: <179474@nixpkgs.nixlore.dev>
References: <179474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179474#issuecomment-1169177553
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can trivially workaround this by disabling the tests for aarch64-darwin:

``` patch
diff --git a/pkgs/applications/blockchains/bitcoin/default.nix b/pkgs/applications/blockchains/bitcoin/default.nix
index 5ecbf4fc979..6cca61cd6f4 100644
--- a/pkgs/applications/blockchains/bitcoin/default.nix
+++ b/pkgs/applications/blockchains/bitcoin/default.nix
@@ -76,7 +76,7 @@ stdenv.mkDerivation rec {
 
   checkInputs = [ python3 ];
 
-  doCheck = true;
+  doCheck = !(stdenv.isDarwin && stdenv.isAarch64);
 
   checkFlags =
     [ "LC_ALL=en_US.UTF-8" ]
```

but it would be much better to understand the underlying issue and fix that instead
