From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/samba-wsdd: Add `openFirewall` option
Date: Thu, 15 Dec 2022 15:46:54 +0000
Message-ID: <206088.c1353297507@nixpkgs.nixlore.dev>
In-Reply-To: <206088@nixpkgs.nixlore.dev>
References: <206088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206088#issuecomment-1353297507
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Created a bug report - https://github.com/christgau/wsdd/issues/162
Temp fix:
```diff
diff --git a/pkgs/servers/wsdd/default.nix b/pkgs/servers/wsdd/default.nix
index a0a8421a7c2..f8a6ac6821c 100644
--- a/pkgs/servers/wsdd/default.nix
+++ b/pkgs/servers/wsdd/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, makeWrapper, nixosTests, python3 }:
+{ lib, stdenv, fetchFromGitHub, makeWrapper, nixosTests, python39 }:

 stdenv.mkDerivation rec {
   pname = "wsdd";
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {

   nativeBuildInputs = [ makeWrapper ];

-  buildInputs = [ python3 ];
+  buildInputs = [ python39 ];

   patches = [
     # Increase timeout to socket urlopen

```
