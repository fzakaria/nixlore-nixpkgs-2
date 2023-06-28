From: "ralismark" <ralismark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astrometry.net: init at 0.94
Date: Wed, 28 Jun 2023 22:43:28 +0000
Message-ID: <225856.rc1245894947@nixpkgs.nixlore.dev>
In-Reply-To: <225856@nixpkgs.nixlore.dev>
References: <225856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225856#discussion_r1245894947
X-GitHub-Login: ralismark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -266,6 +266,8 @@ with pkgs;
>  
>    astrolog = callPackage ../applications/science/astronomy/astrolog { };
>  
> +  astrometry.net = callPackage ../applications/science/astronomy/astrometry.net { };

Outside of `pname`, the package name shouldn't include a dot, but instead something like `astrometry-net`. Including a dot here makes it equivalent to
```
astrometry = {
  net = callPackage ../applications/science/astronomy/astrometry.net { };
};
```
as a attrset with a single key.

An example of this elsewhere is [`wheezy.captcha`](https://github.com/NixOS/nixpkgs/blob/59713b5555cc182545f81422c596089e871c9103/pkgs/development/python-modules/wheezy-captcha/default.nix), which gets renamed to `wheezy-captcha`.
