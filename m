From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sublime4: add libcurl to application library path
Date: Mon, 13 Dec 2021 15:27:14 +0000
Message-ID: <150471.rc767861975@nixpkgs.nixlore.dev>
In-Reply-To: <150471.rc767732133@nixpkgs.nixlore.dev>
References: <150471@nixpkgs.nixlore.dev> <150471.rc767732133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150471#discussion_r767861975
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/sublime/4/common.nix b/pkgs/applications/editors/sublime/4/common.nix
> @@ -23,7 +23,7 @@ let
>      "x86_64-linux" = "x64";
>    }.${stdenv.hostPlatform.system};
>  
> -  libPath = lib.makeLibraryPath [ xorg.libX11 xorg.libXtst glib libglvnd openssl gtk3 cairo pango ];
> +  libPath = lib.makeLibraryPath [ xorg.libX11 xorg.libXtst glib libglvnd openssl gtk3 cairo pango curl.out ];

I think you must have made some mistake when trying that. I tried it before commenting and retried it now again and it seems to work as expected. if you use just `curl` it works. Either that or perhaps https://github.com/NixOS/nixpkgs/pull/147804 fixed this in some mysterious way.

This is the patch I made to your PR:

```diff
diff --git a/pkgs/applications/editors/sublime/4/common.nix b/pkgs/applications/editors/sublime/4/common.nix
index 777ee84a39b..81eaa442425 100644
--- a/pkgs/applications/editors/sublime/4/common.nix
+++ b/pkgs/applications/editors/sublime/4/common.nix
@@ -23,7 +23,7 @@ let
     "x86_64-linux" = "x64";
   }.${stdenv.hostPlatform.system};
 
-  libPath = lib.makeLibraryPath [ xorg.libX11 xorg.libXtst glib libglvnd openssl gtk3 cairo pango curl.out ];
+  libPath = lib.makeLibraryPath [ xorg.libX11 xorg.libXtst glib libglvnd openssl gtk3 cairo pango curl ];
 in let
   binaryPackage = stdenv.mkDerivation {
     pname = "${pname}-bin";
```

and test
```
$ NIXPKGS_ALLOW_UNFREE=1 nix-build -A sublime4
/nix/store/0jnq3rdl62d69f0vc0d2zq90g1rs7jk6-sublimetext4-4121
$ ./result/bin/subl  
```

note that there are no more errors.
