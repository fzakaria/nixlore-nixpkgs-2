From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_wibo:_0.2.0_=E2=86=92_0.2.4?=
Date: Tue, 30 Aug 2022 18:07:19 +0000
Message-ID: <188797.rc958786218@nixpkgs.nixlore.dev>
In-Reply-To: <188797.rc957612620@nixpkgs.nixlore.dev>
References: <188797@nixpkgs.nixlore.dev> <188797.rc957612620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188797#discussion_r958786218
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/wibo/default.nix b/pkgs/applications/emulators/wibo/default.nix
> @@ -1,24 +1,40 @@
> [...]
> +    unzip
>    ];
>  
> +  doCheck = true;
> +  # Test step from https://github.com/decompals/wibo/blob/main/.github/workflows/ci.yml
> +  checkPhase = let
> +    gc = fetchurl {
> +      url = "https://cdn.discordapp.com/attachments/727918646525165659/917185027656286218/GC_WII_COMPILERS.zip";

Right, we would also have to wrap the checkPhase in an `optionalString doCheck` so that gc would not evaluate when allowUnfree = false.

```diff
   doCheck = false;
   # Test step from https://github.com/decompals/wibo/blob/main/.github/workflows/ci.yml
   checkPhase = let
-    gc = fetchurl {
-      url = "https://cdn.discordapp.com/attachments/727918646525165659/917185027656286218/GC_WII_COMPILERS.zip";
-      hash = "sha256-iT5i/PUe37aEB9zoW0k+ic9ZDnkWn6Us6IOHtsjI9qc=";
+    gc = srcOnly {
+      name = "GC_WII_COMPILERS";
+      src = fetchurl {
+        url = "https://cdn.discordapp.com/attachments/727918646525165659/917185027656286218/GC_WII_COMPILERS.zip";
+        hash = "sha256-iT5i/PUe37aEB9zoW0k+ic9ZDnkWn6Us6IOHtsjI9qc=";
+      };
+      meta.license = lib.licenses.unfree;
     };
-  in ''
+  in lib.optionalString doCheck ''
     unzip ${gc}
     MWCIncludes=. ./wibo GC/2.7/mwcceppc.exe -c ../test/test.c
     file test.o | grep "ELF 32-bit"
```

I think this is important because Hydra should not under any circumstance download and serve GC_WII_COMPILERS.
