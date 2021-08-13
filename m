From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinentry: remove multiple outputs
Date: Fri, 13 Aug 2021 08:06:13 +0000
Message-ID: <133542.rc688325498@nixpkgs.nixlore.dev>
In-Reply-To: <133542.patch.a270c43ea1a8@nixpkgs.nixlore.dev>
References: <133542@nixpkgs.nixlore.dev> <133542.patch.a270c43ea1a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133542#discussion_r688325498
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8054,15 +8054,15 @@ with pkgs;
>  
>    phosh = callPackage ../applications/window-managers/phosh { };
>  
> -  pinentry = libsForQt5.callPackage ../tools/security/pinentry {
> +  pinentryFlavors = callPackages ../tools/security/pinentry {
>      libcap = if stdenv.isDarwin then null else libcap;
>    };

```suggestion
  pinentryFlavors = lib.recurseIntoAttrs (callPackages ../tools/security/pinentry {
    libcap = if stdenv.isDarwin then null else libcap;
  });
```

To make them show on hydra.
