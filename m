From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [WIP] Peertube package (opening for collaboration+help)
Date: Thu, 09 Sep 2021 21:06:05 +0000
Message-ID: <137220.c916436247@nixpkgs.nixlore.dev>
In-Reply-To: <137220@nixpkgs.nixlore.dev>
References: <137220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137220#issuecomment-916436247
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mohe2015 to use nodejs v16_x needed add `nodejs = pkgs.nodejs-16_x;`
```
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 69c104b89aa..eba82840809 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26874,7 +26874,9 @@ with pkgs;

   peek = callPackage ../applications/video/peek { };

-  peertube = callPackage ../servers/peertube { };
+  peertube = callPackage ../servers/peertube {
+    nodejs = pkgs.nodejs-16_x;
+  };

   pflask = callPackage ../os-specific/linux/pflask {};
```
The package error building after this commit - https://github.com/Chocobozzz/PeerTube/commit/134006b0d4528c07f0022c6e75257bf9fedbfebb
The `esbuild` module is not installed correctly:
```
Generating browser application bundles (phase: building).../build/peertube-3.4.0/client/node_modules/esbuild/bin/esbuild:2
throw new Error(`esbuild: Failed to install correctly
^

Error: esbuild: Failed to install correctly

Make sure you don't have "ignore-scripts" set to true. You can check this with
"npm config get ignore-scripts". If that returns true you can reset it back to
false using "npm config set ignore-scripts false" and then reinstall esbuild.

If you're using npm v7, make sure your package-lock.json file contains either
"lockfileVersion": 1 or the code "hasInstallScript": true. If it doesn't have
either of those, then it is likely the case that a known bug in npm v7 has
corrupted your package-lock.json file. Regenerating your package-lock.json file
should fix this issue.

    at Object.<anonymous> (/build/peertube-3.4.0/client/node_modules/esbuild/bin/esbuild:2:7)
    at Module._compile (internal/modules/cjs/loader.js:1072:14)
    at Object.Module._extensions..js (internal/modules/cjs/loader.js:1101:10)
    at Module.load (internal/modules/cjs/loader.js:937:32)
    at Function.Module._load (internal/modules/cjs/loader.js:778:12)
    at Function.executeUserEntryPoint [as runMain] (internal/modules/run_main.js:76:12)
    at internal/main/run_main_module.js:17:47
```
The `esbuild` package is already in nixpkgs, but I was unable to add it - not found `esbuild` binary on build.
