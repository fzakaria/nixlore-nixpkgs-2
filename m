From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openimageio2: 2.2.17.0 -> 2.4.6.1
Date: Tue, 27 Dec 2022 22:47:28 +0000
Message-ID: <208013.c1366227252@nixpkgs.nixlore.dev>
In-Reply-To: <208013@nixpkgs.nixlore.dev>
References: <208013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208013#issuecomment-1366227252
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not part of your original changes, so I cannot create "suggestions".

You may consider to replace the `postPatch` in https://github.com/NixOS/nixpkgs/pull/208013/files#diff-1986409fd6747fb3793cc3a0cb1ea89b703e2e04372f66df8d0ad6daf0706400R72-R77 with an upstream patch:

```diff
--- a/pkgs/development/libraries/opencolorio/default.nix
+++ b/pkgs/development/libraries/opencolorio/default.nix
@@ -43,6 +52,12 @@ stdenv.mkDerivation rec {
       revert = true;
       sha256 = "sha256-0DF+lwi2nfkUFG0wYvL3HYbhZS6SqGtPWoOabrFS1Eo=";
     })
+
+    (fetchpatch {
+      name = "pkg-config-absolute-path.patch";
+      url = "https://github.com/AcademySoftwareFoundation/OpenColorIO/pull/1720.patch";
+      sha256 = "sha256-IhL8p6OQPEeYGOechqbAHTPCKXG7VVHRIoCiHkA85HE=";
+    })
   ];

   nativeBuildInputs = [ cmake ];
```
