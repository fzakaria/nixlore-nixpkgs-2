From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tinycss2: fix failing tests
Date: Tue, 23 Jun 2020 23:18:16 +0000
Message-ID: <91364.rc444559598@nixpkgs.nixlore.dev>
In-Reply-To: <91364.patch.317e4261893f@nixpkgs.nixlore.dev>
References: <91364@nixpkgs.nixlore.dev> <91364.patch.317e4261893f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91364#discussion_r444559598
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tinycss2/default.nix b/pkgs/development/python-modules/tinycss2/default.nix
> @@ -12,7 +12,14 @@ buildPythonPackage rec {
>      sha256 = "1kw84y09lggji4krkc58jyhsfj31w8npwhznr7lf19d0zbix09v4";
>    };
>  
> -  patches = [ ./remove-redundant-dependency.patch ];
> +  patches = [
> +    ./remove-redundant-dependency.patch
> +    # remove this patch on next version bump

I usually like to know why a patch is being applied. You already did the other half (saying when it's ready to remove) :+1: 
```suggestion
    # fixes tests, remove this patch on next version bump
```
