From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] installation-cd: add more guest tools to NixOS graphical installation base
Date: Sat, 14 May 2022 09:17:24 +0000
Message-ID: <172668.c1126677698@nixpkgs.nixlore.dev>
In-Reply-To: <172668@nixpkgs.nixlore.dev>
References: <172668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172668#issuecomment-1126677698
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I noticed that there are 2 ffmpeg packages in graphical iso image. Can this be fixed somehow?
> 
> thats because of
> 
> ```
>   pipewire = callPackage ../development/libraries/pipewire {
>     # ffmpeg depends on SDL2 which depends on pipewire by default.
>     # Break the cycle by disabling pipewire support in our ffmpeg.
>     ffmpeg = ffmpeg.override {
>       SDL2 = SDL2.override {
>         pipewireSupport = false;
>       };
>     };
>   };
> ```

```diff
diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix
index 0e4feba2282..2730e4dbf0b 100644
--- a/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix
+++ b/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix
@@ -59,4 +59,14 @@ with lib;
     glxinfo
   ];

+  nixpkgs.overlays = [
+    (self: super: {
+      ffmpeg_4 = super.ffmpeg_4.override {
+        SDL2 = super.SDL2.override {
+          pipewireSupport = false;
+        };
+      };
+    })
+  ];
+
 }
```
ISO image is reduced on 9 Mb.
