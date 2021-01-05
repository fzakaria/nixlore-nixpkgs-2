From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meteor: enable on darwin
Date: Tue, 05 Jan 2021 16:40:51 +0000
Message-ID: <93615.c754752145@nixpkgs.nixlore.dev>
In-Reply-To: <93615@nixpkgs.nixlore.dev>
References: <93615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93615#issuecomment-754752145
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff lgtm but you may like this better:

```diff
diff --git i/pkgs/servers/meteor/default.nix w/pkgs/servers/meteor/default.nix
index c63d0e37f44..6c0d9ac7174 100644
--- i/pkgs/servers/meteor/default.nix
+++ w/pkgs/servers/meteor/default.nix
@@ -5,22 +5,22 @@ let
 
   inherit (stdenv.hostPlatform) system;
 
-  suffix = {
-    x86_64-linux = "linux.x86_64";
-    x86_64-darwin = "osx.x86_64";
-  }.${system};
+  srcs = {
+    x86_64-linux = {
+      url = "https://static-meteor.netdna-ssl.com/packages-bootstrap/${version}/meteor-bootstrap-os.linux.x86_64.tar.gz";
+      sha256 = "0l3zc76djzypvc0dm5ikv5ybb6574qd6kdbbkarzc2dxx64wkyvb";
+    };
+    x86_64-darwin = {
+      url = "https://static-meteor.netdna-ssl.com/packages-bootstrap/${version}/meteor-bootstrap-os.osx.x86_64.tar.gz";
+      sha256 = "01gn3m6qacp3ibvp0rcvm2pq7fi1xds02ws0irypldh7vz3930jl";
+    };
+  };
 in
 
 stdenv.mkDerivation {
   inherit version;
   pname = "meteor";
-  src = fetchurl {
-    url = "https://static-meteor.netdna-ssl.com/packages-bootstrap/${version}/meteor-bootstrap-os.${suffix}.tar.gz";
-    sha256 = {
-      x86_64-linux = "0l3zc76djzypvc0dm5ikv5ybb6574qd6kdbbkarzc2dxx64wkyvb";
-      x86_64-darwin = "01gn3m6qacp3ibvp0rcvm2pq7fi1xds02ws0irypldh7vz3930jl";
-    }.${system};
-  };
+  src = srcs.${system};
 
   #dontStrip = true;
 
@@ -95,7 +95,7 @@ stdenv.mkDerivation {
     description = "Complete open source platform for building web and mobile apps in pure JavaScript";
     homepage = "http://www.meteor.com";
     license = licenses.mit;
-    platforms = [ "x86_64-linux" "x86_64-darwin" ];
+    platforms = builtins.attrNames srcs;
     maintainers = with maintainers; [ cstrahan ];
   };
 }
```

As this involves less nix variables :).
