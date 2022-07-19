From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dive now failing to build on Darwin
Date: Tue, 19 Jul 2022 00:26:18 +0000
Message-ID: <181991.c1188464843@nixpkgs.nixlore.dev>
In-Reply-To: <181991@nixpkgs.nixlore.dev>
References: <181991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181991#issuecomment-1188464843
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like dive doesn't build with go 1.18 yet. You can fix it with:
```diff
--- i/pkgs/top-level/all-packages.nix
+++ w/pkgs/top-level/all-packages.nix
@@ -15733,7 +15733,9 @@ with pkgs;
       binutils = binutils;
     };
 
-  dive = callPackage ../development/tools/dive { };
+  dive = callPackage ../development/tools/dive {
+    buildGoModule = buildGo117Module;
+  };
 
   doclifter = callPackage ../development/tools/misc/doclifter { };
 
```
