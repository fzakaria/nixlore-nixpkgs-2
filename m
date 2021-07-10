From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] psi-plus: add more build options
Date: Sat, 10 Jul 2021 03:54:29 +0000
Message-ID: <129710.rc667285132@nixpkgs.nixlore.dev>
In-Reply-To: <129710.rc666857708@nixpkgs.nixlore.dev>
References: <129710@nixpkgs.nixlore.dev> <129710.rc666857708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129710#discussion_r667285132
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/psi-plus/default.nix b/pkgs/applications/networking/instant-messengers/psi-plus/default.nix
> @@ -21,20 +43,30 @@ mkDerivation rec {
> [...]
> +    "-DBUILD_PSIMEDIA=${if enablePsiMedia then "ON" else "OFF"}"
> +  ] ++ (
> +    assert builtins.all builtins.isString extraCmakeFlags; extraCmakeFlags
> +  );
> +
> +  nativeBuildInputs =
> +    [ cmake qttools ]
> +    ++ lib.optional enablePsiMedia pkg-config;

@SuperSandro2000 sorry, I’m missing the point. Here is the diff that `nixpkgs-fmt` against that file gives me:
``` diff
diff --git a/pkgs/applications/networking/instant-messengers/psi-plus/default.nix b/pkgs/applications/networking/instant-messengers/psi-plus/default.nix
index a6a27c7fc0f..14f5a3a1c98 100644
--- a/pkgs/applications/networking/instant-messengers/psi-plus/default.nix
+++ b/pkgs/applications/networking/instant-messengers/psi-plus/default.nix
@@ -1,7 +1,21 @@
-{ lib, mkDerivation, fetchFromGitHub, cmake
-, qtbase, qtmultimedia, qtx11extras, qttools
-, libidn, qca-qt5, libXScrnSaver, hunspell
-, libsecret, libgcrypt, libotr, html-tidy, libgpgerror, libsignal-protocol-c
+{ lib
+, mkDerivation
+, fetchFromGitHub
+, cmake
+, qtbase
+, qtmultimedia
+, qtx11extras
+, qttools
+, libidn
+, qca-qt5
+, libXScrnSaver
+, hunspell
+, libsecret
+, libgcrypt
+, libotr
+, html-tidy
+, libgpgerror
+, libsignal-protocol-c
 , usrsctp
 
 , chatType ? "basic" # See the assertion below for available options
@@ -10,19 +24,19 @@
 
 , enablePlugins ? true
 
-# Voice messages
+  # Voice messages
 , voiceMessagesSupport ? true
 , gst_all_1
 
 , enablePsiMedia ? false
 , pkg-config
 
-, extraCmakeFlags ? [] # In addition to existing ones
+, extraCmakeFlags ? [ ] # In addition to existing ones
 }:
 
 assert builtins.elem (lib.toLower chatType) [
-  "basic"     # Basic implementation, no web stuff involved
-  "webkit"    # Legacy one, based on WebKit (see https://wiki.qt.io/Qt_WebKit)
+  "basic" # Basic implementation, no web stuff involved
+  "webkit" # Legacy one, based on WebKit (see https://wiki.qt.io/Qt_WebKit)
   "webengine" # QtWebEngine (see https://wiki.qt.io/QtWebEngine)
 ];
 
@@ -56,9 +70,19 @@ mkDerivation rec {
 
   buildInputs =
     [
-      qtbase qtmultimedia qtx11extras
-      libidn qca-qt5 libXScrnSaver hunspell
-      libsecret libgcrypt libotr html-tidy libgpgerror libsignal-protocol-c
+      qtbase
+      qtmultimedia
+      qtx11extras
+      libidn
+      qca-qt5
+      libXScrnSaver
+      hunspell
+      libsecret
+      libgcrypt
+      libotr
+      html-tidy
+      libgpgerror
+      libsignal-protocol-c
       usrsctp
     ]
     ++ lib.optionals voiceMessagesSupport [
```
