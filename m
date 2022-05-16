From: "tomjnixon" <tomjnixon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zoom-us: 5.9.6.2225 -> 5.10.0.2450
Date: Mon, 16 May 2022 16:14:59 +0000
Message-ID: <166085.c1127868140@nixpkgs.nixlore.dev>
In-Reply-To: <166085@nixpkgs.nixlore.dev>
References: <166085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166085#issuecomment-1127868140
X-GitHub-Login: tomjnixon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I found the issue!

It seems like it inspects the executable name (rather than just argv[0]), and so "-wrapped" makes its way into the message sent to the socket that's used for IPC (if you're looking in strace it's something like `/run/user/1001/qtsingleapp-zoomwr-3e9`).

With the wrapper changed to `.zoom` SSO at least works. The latest version seems ok too.

```diff
diff --git a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
index 0983288f227..805aa799eb3 100644
--- a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
+++ b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
@@ -37,11 +37,11 @@
 }:
 
 let
-  version = "5.10.0.2450";
+  version = "5.10.4.2845";
   srcs = {
     x86_64-linux = fetchurl {
       url = "https://zoom.us/client/${version}/zoom_x86_64.pkg.tar.xz";
-      sha256 = "CoK7kqUXnFmlFb81K7722wIAb2OOTg6NQneo1bD6cYw=";
+      sha256 = "9gspydrGaEjzAM0nK1u0XNm07HTupJ2wnPxCFWy+Nts=";
     };
   };
 
@@ -116,7 +116,9 @@ stdenv.mkDerivation rec {
     done
 
     # ZoomLauncher sets LD_LIBRARY_PATH before execing zoom
-    wrapProgram $out/opt/zoom/zoom \
+    # IPC breaks if the executable name does not end in 'zoom'
+    mv $out/opt/zoom/zoom $out/opt/zoom/.zoom
+    makeWrapper $out/opt/zoom/.zoom $out/opt/zoom/zoom \
       --prefix LD_LIBRARY_PATH ":" ${libs}
 
     rm $out/bin/zoom
```
