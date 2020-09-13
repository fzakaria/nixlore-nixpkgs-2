From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fac-build: init at 0.5.3
Date: Sun, 13 Sep 2020 07:01:57 +0000
Message-ID: <97868.rc487491391@nixpkgs.nixlore.dev>
In-Reply-To: <97868.patch.16beff405dd7@nixpkgs.nixlore.dev>
References: <97868@nixpkgs.nixlore.dev> <97868.patch.16beff405dd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97868#discussion_r487491391
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/fac/default.nix b/pkgs/development/tools/build-managers/fac/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +      source files are added to a (git) repo. An important feature of fac
> +      is that it automatically handles dependencies, rather than either
> +      complaining about them or giving an incorrect build. Currently, fac
> +      only runs on linux systems, but on those systems it is incredibly
> +      easy to use!
> +    '';
> +    homepage = "https://physics.oregonstate.edu/~roundyd/fac";
> +    license = [ licenses.gpl2 ];

```suggestion
    license = licenses.gpl2Plus;
```

Should not be in a list. Also, `gpl2` is deprecated and should be `gpl2Only` or `gpl2Plus`. The readme states

> Fac is free software, and is licensed under the GNU General Public License, version 2 or later.

So, `gpl2Plus` is the correct license.
