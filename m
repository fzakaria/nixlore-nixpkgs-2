From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mysql 8.0.22 -> 8.0.25
Date: Thu, 08 Jul 2021 12:30:27 +0000
Message-ID: <129551.c876398867@nixpkgs.nixlore.dev>
In-Reply-To: <129551@nixpkgs.nixlore.dev>
References: <129551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129551#issuecomment-876398867
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turned out to be `protobuf`:
```
~/nixpkgs (master)> git diff pkgs/top-level/all-packages.nix                                                                                                                                                                                                                          
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1e3d3178ea0..90354ed208a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19798,8 +19798,8 @@ in
     inherit (darwin) cctools developer_cmds;
     inherit (darwin.apple_sdk.frameworks) CoreServices;
     boost = boost173; # Configure checks for specific version.
-    protobuf = protobuf3_7;
-    icu =  icu67;
+    protobuf = protobuf3_11;
+    icu = icu67;
   };
 
   mysql_jdbc = callPackage ../servers/sql/mysql/jdbc { };
```

Since `mysql-8.x` they upgraded to `protobuf-3.11`. I also built with `"-DCMAKE_CXX_FLAGS=-std=c++14" # currently c++17 seems to not be supported` but i'm not sure if that is an actual hard requirement or not. You should probably verify.

Thanks for tackling this! Much appreciated :heart:
