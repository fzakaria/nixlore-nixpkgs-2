From: "noughtmare" <noughtmare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tribler: 7.4.4 -> 7.10.0
Date: Wed, 14 Jul 2021 18:44:52 +0000
Message-ID: <128145.rc669865324@nixpkgs.nixlore.dev>
In-Reply-To: <128145.rc659191551@nixpkgs.nixlore.dev>
References: <128145@nixpkgs.nixlore.dev> <128145.rc659191551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128145#discussion_r669865324
X-GitHub-Login: noughtmare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -9030,6 +9038,10 @@ in {
>  
>    weasyprint = callPackage ../development/python-modules/weasyprint { };
>  
> +  webargs = callPackage ../development/python-modules/webargs { };
> +
> +  webargs5 = callPackage ../development/python-modules/webargs/5.nix { };

You could do it like this:

```diff
diff --git a/pkgs/development/python-modules/aiohttp-apispec/default.nix b/pkgs/development/python-modules/aiohttp-apispec/default.nix
index 31783867456..31fa0d122fc 100644
--- a/pkgs/development/python-modules/aiohttp-apispec/default.nix
+++ b/pkgs/development/python-modules/aiohttp-apispec/default.nix
@@ -2,6 +2,16 @@
 , aiohttp, webargs, apispec3, jinja2
 }:
 
+let
+  webargs5 = webargs.overridePythonAttrs (oldAttrs: rec {
+    version = "5.5.3";
+    src = oldAttrs.src.override {
+      inherit version;
+      sha256 = "16pjzc265yx579ijz5scffyfd1vsmi87fdcgnzaj2by6w2i445l7";
+    };
+    doCheck = false;
+  });
+in
 buildPythonPackage rec {
   pname = "aiohttp-apispec";
   version = "2.2.1";
@@ -12,7 +22,7 @@ buildPythonPackage rec {
     sha256 = "0hhlmh3mc3xg68znsxyhypb5k12vg59yf72qkyw6ahg8zy3qfz2m";
   };
 
-  propagatedBuildInputs = [ aiohttp webargs apispec3 jinja2 ];
+  propagatedBuildInputs = [ aiohttp webargs5 apispec3 jinja2 ];
 
   # No idea how to run the tests
   doCheck = false;
```

Of course the `doCheck = false` is still problematic.

Edit: Thinking about this again, I don't think this is a good idea. If somebody wants to change the main `webargs` then it could break this modification. Having a separate `/5.nix` package avoids that problem.
