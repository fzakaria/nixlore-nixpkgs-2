From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosquitto: use libwebsockets 4.x
Date: Fri, 21 May 2021 20:06:30 +0000
Message-ID: <123917.c846224742@nixpkgs.nixlore.dev>
In-Reply-To: <123917@nixpkgs.nixlore.dev>
References: <123917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123917#issuecomment-846224742
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to work.

```diff
diff --git a/pkgs/development/libraries/libwebsockets/default.nix b/pkgs/development/libraries/libwebsockets/default.nix
index c62aa77c61a..1ce6a910944 100644
--- a/pkgs/development/libraries/libwebsockets/default.nix
+++ b/pkgs/development/libraries/libwebsockets/default.nix
@@ -16,11 +16,14 @@ let
 
     nativeBuildInputs = [ cmake ];
 
+    isVersion4 = (lib.versions.major version) == "4";
+
     cmakeFlags = [
       "-DLWS_WITH_PLUGINS=ON"
       "-DLWS_WITH_IPV6=ON"
       "-DLWS_WITH_SOCKS5=ON"
-    ] ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) "-DLWS_WITHOUT_TESTAPPS=ON";
+    ] ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) "-DLWS_WITHOUT_TESTAPPS=ON"
+      ++ lib.optional isVersion4 "-DLWS_WITH_EXTERNAL_POLL=ON";
 
     NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isGNU "-Wno-error=unused-but-set-variable";
 
diff --git a/pkgs/servers/mqtt/mosquitto/default.nix b/pkgs/servers/mqtt/mosquitto/default.nix
index 4f41e6c9637..69510d51fcd 100644
--- a/pkgs/servers/mqtt/mosquitto/default.nix
+++ b/pkgs/servers/mqtt/mosquitto/default.nix
@@ -8,7 +8,7 @@
 , cjson
 , libuuid
 , libuv
-, libwebsockets
+, libwebsockets_4_1
 , openssl
 , withSystemd ? stdenv.isLinux
 , systemd
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
     cjson
     libuuid
     libuv
-    libwebsockets
+    libwebsockets_4_1
     openssl
   ] ++ lib.optional withSystemd systemd;
```
