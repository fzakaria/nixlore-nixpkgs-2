From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk2: cap MACOSX_DEPLOYMENT_TARGET at 10.16
Date: Wed, 19 May 2021 21:47:27 +0000
Message-ID: <123726.rc635606407@nixpkgs.nixlore.dev>
In-Reply-To: <123726.patch.2426cc731aa0@nixpkgs.nixlore.dev>
References: <123726@nixpkgs.nixlore.dev> <123726.patch.2426cc731aa0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123726#discussion_r635606407
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk/2.x.nix b/pkgs/development/libraries/gtk/2.x.nix
> @@ -61,6 +61,10 @@ stdenv.mkDerivation rec {
>      ++ optionals cupsSupport [ cups ]
>      ++ optionals stdenv.isDarwin [ AppKit Cocoa ];
>  
> +  preConfigure = lib.optionalString (lib.versionAtLeast stdenv.hostPlatform.darwinMinVersion "11") ''

to avoid mass linux rebuild
```suggestion
  preConfigure = lib.optionalString (lib.versionAtLeast stdenv.hostPlatform.darwinMinVersion "11" && stdenv.isDarwin) ''
```
