From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlint: override requirements
Date: Mon, 05 Jul 2021 23:56:23 +0000
Message-ID: <129169.c874372870@nixpkgs.nixlore.dev>
In-Reply-To: <129169@nixpkgs.nixlore.dev>
References: <129169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129169#issuecomment-874372870
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since there is a derivation for Click 7.1.2, would it make sense to use this one? I've managed to do that by changing all-packages.nix like so:
> 
> ```
> gitlint = python3Packages.callPackage ../tools/misc/gitlint {
>   click = python3Packages.callPackage ../development/python-modules/click/7.nix { };
> };
> ```

overwriteAttr is the preferred way for applications and we try very hard to not have multiple versions of pythonPackages because mixing them causes issues.
