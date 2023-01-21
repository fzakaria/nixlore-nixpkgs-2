From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nheko: build with gcc 11
Date: Sat, 21 Jan 2023 01:34:08 +0000
Message-ID: <211776.c1399133649@nixpkgs.nixlore.dev>
In-Reply-To: <211776@nixpkgs.nixlore.dev>
References: <211776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211776#issuecomment-1399133649
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `qt5.mkDerivation` function has been deprecated in https://github.com/NixOS/nixpkgs/pull/108888
```diff
diff --git a/pkgs/applications/networking/instant-messengers/nheko/default.nix b/pkgs/applications/networking/instant-messengers/nheko/default.nix
index 680833ca2e6..09819510136 100644
--- a/pkgs/applications/networking/instant-messengers/nheko/default.nix
+++ b/pkgs/applications/networking/instant-messengers/nheko/default.nix
@@ -1,6 +1,5 @@
 { lib
 , stdenv
-, mkDerivation
 , fetchFromGitHub
 , cmake
 , asciidoc
@@ -24,6 +23,7 @@
 , qtmultimedia
 , qtquickcontrols2
 , qttools
+, wrapQtAppsHook
 , re2
 , spdlog
 , voipSupport ? true
@@ -31,7 +31,7 @@
 , libnice
 }:

-mkDerivation rec {
+stdenv.mkDerivation rec {
   pname = "nheko";
   version = "0.11.1";

@@ -47,6 +47,7 @@ mkDerivation rec {
     cmake
     lmdbxx
     pkg-config
+    wrapQtAppsHook
   ];

   buildInputs = [
```

Edit: the linking error persists, guess that we just cannot bypass [that problem](https://github.com/NixOS/nixpkgs/issues/208412) introduced in our bootstrap process.
