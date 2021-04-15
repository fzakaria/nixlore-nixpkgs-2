From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libreddit: init at 0.10.1
Date: Thu, 15 Apr 2021 06:34:45 +0000
Message-ID: <113185.rc613792397@nixpkgs.nixlore.dev>
In-Reply-To: <113185.rc611680729@nixpkgs.nixlore.dev>
References: <113185@nixpkgs.nixlore.dev> <113185.rc611680729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113185#discussion_r613792397
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/libreddit.nix b/nixos/tests/libreddit.nix
> @@ -0,0 +1,19 @@
> [...]
> +
> +{
> +  name = "libreddit";
> +  meta.maintainers = with maintainers; [ fab ];
> +
> +  nodes.machine =
> +    { pkgs, ... }:
> +    { services.libreddit.enable = true; };

I tried to test whether this is possible via this test:

```diff
diff --git i/pkgs/development/python-modules/fn/default.nix w/pkgs/development/python-modules/fn/default.nix
index f64d1a3d122..58daa823225 100644
--- i/pkgs/development/python-modules/fn/default.nix
+++ w/pkgs/development/python-modules/fn/default.nix
@@ -1,8 +1,13 @@
-{ lib, buildPythonPackage, fetchPypi }:
+{ lib, buildPythonPackage, fetchPypi, requests, curl }:
 
 buildPythonPackage rec {
   pname = "fn";
   version = "0.4.3";
+  postInstall = ''
+    python -m http.server 8000 &
+    curl http://0.0.0.0:8000
+  '';
+  nativeBuildInputs = [ requests curl ];
 
   meta = {
     description = ''
diff --git i/pkgs/top-level/python-packages.nix w/pkgs/top-level/python-packages.nix
index 04f95fb3d64..c2cf5556d97 100644
--- i/pkgs/top-level/python-packages.nix
+++ w/pkgs/top-level/python-packages.nix
@@ -2537,7 +2537,7 @@ in {
 
   flux-led = callPackage ../development/python-modules/flux-led { };
 
-  fn = callPackage ../development/python-modules/fn { };
+  fn = callPackage ../development/python-modules/fn { inherit (pkgs) curl; };
 
   fnvhash = callPackage ../development/python-modules/fnvhash { };
 
```

Surprisingly the command launching the http server didn't fail, but from some reason `curl` failed.. 

It's easier in general I think to maintain the test via a dedicated nixos test. In the future maintainers might want to test more things there and it'd be less comfortable to put it in the `checkPhase` - it'd require rebuilding most of the package just for changing / improving the test.
