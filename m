From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm-tss2: allow disabling tests
Date: Mon, 31 Jul 2023 17:31:19 +0000
Message-ID: <245332.r1555420641@nixpkgs.nixlore.dev>
In-Reply-To: <245332@nixpkgs.nixlore.dev>
References: <245332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245332#pullrequestreview-1555420641
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

(I would have appreciated a notification on that)

I'd prefer something like:
```
diff --git a/pkgs/development/libraries/tpm2-tss/default.nix b/pkgs/development/libraries/tpm2-tss/default.nix
index 9d7cb73cc539..e65a01042c29 100644
--- a/pkgs/development/libraries/tpm2-tss/default.nix
+++ b/pkgs/development/libraries/tpm2-tss/default.nix
@@ -29,6 +29,9 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     autoreconfHook autoconf-archive pkg-config doxygen perl
     shadow
+  ] ++ lib.optionals (stdenv.buildPlatform == stdenv.hostPlatform) [
+    # Technically check inputs, but would be required even if doCheck is disabled
+    iproute2 ibm-sw-tpm2
   ];

   # cmocka is checked / used(?) in the configure script
@@ -41,7 +44,7 @@ stdenv.mkDerivation rec {
   ];

   nativeCheckInputs = [
-    cmocka which openssl procps_pkg iproute2 ibm-sw-tpm2
+    cmocka which openssl procps_pkg
   ];

   strictDeps = true;
```

Also you'll need to target `staging` branch not `staging-next`
