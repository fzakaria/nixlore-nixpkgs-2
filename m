From: "gytis-ivaskevicius" <gytis-ivaskevicius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: introduce withCFlags
Date: Tue, 24 Aug 2021 10:18:24 +0000
Message-ID: <135533.rc694717057@nixpkgs.nixlore.dev>
In-Reply-To: <135533.patch.ef335865917f@nixpkgs.nixlore.dev>
References: <135533@nixpkgs.nixlore.dev> <135533.patch.ef335865917f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135533#discussion_r694717057
X-GitHub-Login: gytis-ivaskevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
> @@ -238,4 +238,23 @@ rec {
>          allowSubstitutes = false;
>        });
>      });
> +

While we are at it maybe we should add something like these:
```suggestion
withStdenv = newStdenv: pkg:
    pkg.override { stdenv = newStdenv; };
    
withSrc = pkg: src: 
    pkg.overrideAttrs (_: { inherit src; });
```
