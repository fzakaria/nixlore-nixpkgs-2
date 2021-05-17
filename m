From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cantata: clean up options handling
Date: Mon, 17 May 2021 01:16:40 +0000
Message-ID: <123306.rc633170609@nixpkgs.nixlore.dev>
In-Reply-To: <123306.rc633163057@nixpkgs.nixlore.dev>
References: <123306@nixpkgs.nixlore.dev> <123306.rc633163057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123306#discussion_r633170609
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/cantata/default.nix b/pkgs/applications/audio/cantata/default.nix
> @@ -54,12 +54,27 @@ let
>    fstat = x: fn:
>      "-DENABLE_${fn}=${if x then "ON" else "OFF"}";
>  
> -  fstats = x:
> -    map (fstat x);
> -
> +  withHttpsSupport = true;

How about dropping the variable and do this instead:

```
{ names = [ "HTTPS_SUPPORT" ]; enable = true; pkgs = [ ]; }
```

I'm a sucker for consistency.....
