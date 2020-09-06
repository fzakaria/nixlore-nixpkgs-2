From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calibre: build with py3 by default
Date: Sun, 06 Sep 2020 14:37:11 +0000
Message-ID: <97270.rc484077909@nixpkgs.nixlore.dev>
In-Reply-To: <97270.patch.3690d1d7fc59@nixpkgs.nixlore.dev>
References: <97270@nixpkgs.nixlore.dev> <97270.patch.3690d1d7fc59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97270#discussion_r484077909
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19691,7 +19691,11 @@ in
> [...]
>    calculix = callPackage ../applications/science/math/calculix {};
>  
> -  calibre = libsForQt5.callPackage ../applications/misc/calibre { };
> +  calibre-py2 = libsForQt5.callPackage ../applications/misc/calibre { pythonPackages = python2Packages; };
> +
> +  calibre-py3 = libsForQt5.callPackage ../applications/misc/calibre { pythonPackages = python3Packages; };
> +
> +  calibre = calibre-py3;

I believe it can make a difference with overlays
```suggestion
  calibre = self.calibre-py3;
```
