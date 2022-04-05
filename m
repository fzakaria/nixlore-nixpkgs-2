From: "whiteley" <whiteley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] zoom.us: darwin support
Date: Tue, 05 Apr 2022 18:21:14 +0000
Message-ID: <166428.rc843132800@nixpkgs.nixlore.dev>
In-Reply-To: <166428.rc843118544@nixpkgs.nixlore.dev>
References: <166428@nixpkgs.nixlore.dev> <166428.rc843118544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166428#discussion_r843132800
X-GitHub-Login: whiteley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
> @@ -71,21 +89,43 @@ stdenv.mkDerivation rec {
> [...]
> +  x86_64-linux = ''
>      runHook preInstall
>      mkdir $out
>      tar -C $out -xf $src
>      mv $out/usr/* $out/
>      runHook postInstall
>    '';
> +  }.${stdenv.hostPlatform.system};

I updated it but re-reading again, you may have meant something more like

```
--- a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
+++ b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
@@ -103,16 +103,16 @@ stdenv.mkDerivation rec {
     cpio
   ];
 
-  installPhase = if stdenv.isDarwin then ''
+  installPhase = ''
     runHook preInstall
+  '' + (if stdenv.isDarwin then ''
     mkdir -p $out/Applications/zoom.us.app
     cp -R . $out/Applications/zoom.us.app
-    runHook postInstall
   '' else ''
-    runHook preInstall
     mkdir $out
     tar -C $out -xf $src
     mv $out/usr/* $out/
+  '') + ''
     runHook postInstall
   '';
 
```

which limits the duplication but I also think results in a bit less readability. I don't love the `if Darwin ... else ...` pattern either as it makes me look forward to folks having to modify all the definitions when someday in the future there is another OS to target!

Happy to update again with the above patch if that is preferred, just let me know.

Thanks for the assistance here, I'm new to the language!
