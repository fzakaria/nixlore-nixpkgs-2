From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podcast: init at 0.17.5
Date: Mon, 23 Nov 2020 16:45:32 +0000
Message-ID: <103203.r536658136@nixpkgs.nixlore.dev>
In-Reply-To: <103203@nixpkgs.nixlore.dev>
References: <103203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103203#pullrequestreview-536658136
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Patch to get it building on darwin:

```patch
diff --git a/pkgs/tools/networking/podcast/default.nix b/pkgs/tools/networking/podcast/default.nix
index 8e4905e909e0..5c3357847cd6 100644
--- a/pkgs/tools/networking/podcast/default.nix
+++ b/pkgs/tools/networking/podcast/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchFromGitHub, rustPlatform, pkgconfig, openssl }:
+{ stdenv, fetchFromGitHub, rustPlatform, pkgconfig, openssl, darwin }:

 rustPlatform.buildRustPackage rec {
   pname = "podcast";
@@ -16,9 +16,10 @@ rustPlatform.buildRustPackage rec {
   cargoPatches = [ ./cargo-lock.patch ];

   nativeBuildInputs = [ pkgconfig ];
-  buildInputs = [ openssl ];
+  buildInputs = [ openssl ]
+  ++ stdenv.lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [ Security ]);

-  meta = with lib; {
+  meta = with stdenv.lib; {
     description = "Command line podcast manager and player";
     homepage = "https://github.com/njaremko/podcast";
     license = licenses.gpl3Only;
```
