From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlr-protocols: init at unstable-2021-11-01
Date: Thu, 25 Nov 2021 20:44:16 +0000
Message-ID: <147296.c979461757@nixpkgs.nixlore.dev>
In-Reply-To: <147296@nixpkgs.nixlore.dev>
References: <147296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147296#issuecomment-979461757
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

please apply
```diff
diff --git a/pkgs/development/libraries/wlroots/protocols.nix b/pkgs/development/libraries/wlroots/protocols.nix
index 3c2478b8e16..a4b56abca74 100644
--- a/pkgs/development/libraries/wlroots/protocols.nix
+++ b/pkgs/development/libraries/wlroots/protocols.nix
@@ -2,26 +2,42 @@
 
 stdenv.mkDerivation rec {
   pname = "wlr-protocols";
-  rev = "d998ee6fc64ea7e066014023653d1271b7702c09";
   version = "unstable-2021-11-01";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
     owner = "wlroots";
     repo = "wlr-protocols";
-    rev = "${rev}";
+    rev = "d998ee6fc64ea7e066014023653d1271b7702c09";
     sha256 = "1vw8b10d1pwsj6f4sr3imvwsy55d3435sp068sj4hdszkxc6axsr";
   };
 
-  depsBuildBuild = [ pkg-config ];
-  nativeBuildInputs = [ wayland-scanner ];
+  checkInputs = [ wayland-scanner ];
+
+  patchPhase = ''
+    substituteInPlace Makefile \
+      --replace "/usr" "$out"
+    substituteInPlace wlr-protocols.pc.in \
+      --replace '=''${pc_sysrootdir}' "="
+  '';
+
+  buildPhase = ''
+    make wlr-protocols.pc
+  '';
 
   installPhase = ''
-    mkdir -pv $out/share/wlr-protocols/unstable
-    install -v --mode=644 -t $out/share/wlr-protocols/unstable ./unstable/*
+    make install-pc
+    mkdir -p $out/share/wlr-protocols/unstable
+    install -Dm644 -t $out/share/wlr-protocols/unstable ./unstable/*
+  '';
+
+  doCheck = true;
+
+  checkPhase = ''
+    make check
   '';
 
-  meta = {
+  meta = with lib; {
     description = "Wayland roots protocol extensions";
     longDescription = ''
       wlr-protocols contains Wayland protocols that add functionality not
@@ -31,8 +47,8 @@ stdenv.mkDerivation rec {
       or some other protocol in wayland-protocols.
     '';
     homepage    = "https://gitlab.freedesktop.org/wlroots/wlr-protocols";
-    license     = lib.licenses.mit; # See file headers
-    platforms   = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ twitchyliquid64 ];
+    license     = licenses.mit; # See file headers
+    platforms   = platforms.linux;
+    maintainers = with maintainers; [ twitchyliquid64 ];
   };
 }
```
