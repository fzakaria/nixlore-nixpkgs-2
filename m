From: "algernon" <algernon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riemann_c_client: Optional TLS support & other changes
Date: Fri, 15 Sep 2023 20:36:30 +0000
Message-ID: <243131.c1721839463@nixpkgs.nixlore.dev>
In-Reply-To: <243131@nixpkgs.nixlore.dev>
References: <243131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243131#issuecomment-1721839463
X-GitHub-Login: algernon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd have one more question @pbsds, if you don't mind: the upstream package has unit tests, should I enable them for the nix package? (there's also a more comprehensive set of tests, but those require a running riemann server, making that run during build would be a *lot* more involved, I imagine)

It'd be pretty much this:

```diff
diff --git a/pkgs/tools/misc/riemann-c-client/default.nix b/pkgs/tools/misc/riemann-c-client/default.nix
index c5dc7994fc9e..e64e9484608d 100644
--- a/pkgs/tools/misc/riemann-c-client/default.nix
+++ b/pkgs/tools/misc/riemann-c-client/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitea, autoreconfHook, pkg-config, file, protobufc
+{ lib, stdenv, fetchFromGitea, autoreconfHook, check, pkg-config, file, protobufc
 ,withWolfSSL ? false, wolfssl
 ,withGnuTLS ? false, gnutls
 ,withJSON ? false, json_c
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
 
   outputs = [ "bin" "dev" "out" ];
 
-  nativeBuildInputs = [ autoreconfHook pkg-config ];
+  nativeBuildInputs = [ autoreconfHook check pkg-config ];
   buildInputs = [ file protobufc ]
     ++ lib.optional withWolfSSL wolfssl
     ++ lib.optional withGnuTLS gnutls
@@ -30,6 +30,7 @@ stdenv.mkDerivation rec {
     ++ lib.optional withGnuTLS "--with-tls=gnutls"
   ;
 
+  doCheck = true;
   enableParallelBuilding = true;
 
   meta = with lib; {
```
