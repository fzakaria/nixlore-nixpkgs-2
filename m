From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir: 1.12.1 -> 1.12.2
Date: Sat, 10 Jul 2021 11:05:16 +0000
Message-ID: <129094.c877618951@nixpkgs.nixlore.dev>
In-Reply-To: <129094@nixpkgs.nixlore.dev>
References: <129094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129094#issuecomment-877618951
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes pleroma:

```diff
diff --git a/pkgs/development/interpreters/elixir/1.12.nix b/pkgs/development/interpreters/elixir/1.12.nix
index 4b631098fe1..ea12d0bce9a 100644
--- a/pkgs/development/interpreters/elixir/1.12.nix
+++ b/pkgs/development/interpreters/elixir/1.12.nix
@@ -1,4 +1,4 @@
-{ mkDerivation }:
+{ mkDerivation, fetchpatch }:

 # How to obtain `sha256`:
 # nix-prefetch-url --unpack https://github.com/elixir-lang/elixir/archive/v${version}.tar.gz
@@ -6,4 +6,16 @@ mkDerivation {
   version = "1.12.2";
   sha256 = "sha256-PQkvBaQQljATt+LA3hWJOFyQessqqR1t6o1J2LHllec=";
   minimumOTPVersion = "22";
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/elixir-lang/elixir/commit/9feda914dcebd1d60a50393b69d7cdce8465bfa2.patch";
+      revert = true;
+      sha256 = "0ha1riicmx0qdm5hsqn7lbly0id79j5gnfkdvqpn6vbd30jv38a9";
+    })
+    (fetchpatch {
+      url = "https://github.com/elixir-lang/elixir/commit/62e1d7137728396776eedb54e3174113b428806f.patch";
+      revert = true;
+      sha256 = "0d56fm0p9xhsvdlv6c6gdg88z6939qawndzkyqs6w2jd2k8fpdqz";
+    })
+  ];
 }
diff --git a/pkgs/development/interpreters/elixir/generic-builder.nix b/pkgs/development/interpreters/elixir/generic-builder.nix
index 646fd70ff8f..d1ed7dbcad2 100644
--- a/pkgs/development/interpreters/elixir/generic-builder.nix
+++ b/pkgs/development/interpreters/elixir/generic-builder.nix
@@ -16,6 +16,7 @@
 , sha256 ? null
 , rev ? "v${version}"
 , src ? fetchFromGitHub { inherit rev sha256; owner = "elixir-lang"; repo = "elixir"; }
+, patches ? []
 } @ args:

 let
@@ -27,7 +28,7 @@ assert versionAtLeast (getVersion erlang) minimumOTPVersion;
 stdenv.mkDerivation ({
   name = "${baseName}-${version}";

-  inherit src version debugInfo;
+  inherit src version debugInfo patches;

   nativeBuildInputs = [ makeWrapper ];
   buildInputs = [ erlang ];

```

IMO someone should file an upstream bug for breaking behaviour in a fix release.
