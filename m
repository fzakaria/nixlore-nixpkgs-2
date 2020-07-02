From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Misc static cross fixes
Date: Thu, 02 Jul 2020 18:54:32 +0000
Message-ID: <91975.rc449209961@nixpkgs.nixlore.dev>
In-Reply-To: <91975.rc449077436@nixpkgs.nixlore.dev>
References: <91975@nixpkgs.nixlore.dev> <91975.rc449077436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91975#discussion_r449209961
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
> @@ -276,4 +280,28 @@ in {
>    libev = super.libev.override { static = true; };
>  
>    libexecinfo = super.libexecinfo.override { enableShared = false; };
> +
> +  xorg = super.xorg.overrideScope' (xorgself: xorgsuper: {

It's possible with something like
```
libXxf86dga = lib.makeOverrideable ({enableStatic, ... } @attrs: super.libXxf86dga.overrideAttrs(oldAttrs: {
} // attrs));
```
but yea, not really worth it.
