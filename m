From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: G'Mic missing from Krita
Date: Sat, 27 Jan 2024 15:43:22 +0000
Message-ID: <163645.c1913190123@nixpkgs.nixlore.dev>
In-Reply-To: <163645@nixpkgs.nixlore.dev>
References: <163645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163645#issuecomment-1913190123
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Making some minor changes to `gmic-qt` you can build the krita plugin: https://github.com/lelgenio/nixpkgs/commit/60827a77c52d88ec65b86d676aa4a6c0f5a2c66c

I've not yet been able to have krita load the plugin though. I've tried creating a symlinkJoin'ed version with the plugin, that **does not work** :confused: 

```nix
{ callPackage, symlinkJoin, krita-plugin-gmic, krita, ... }:
symlinkJoin {
  name = "krita-gmic";
  paths = [
    krita-plugin-gmic
    krita
  ];
  meta.mainProgram = "krita";
}
```

Krita is not logging enough information about where it tried to load the plugin for me to be able to deduce what is going wrong.
