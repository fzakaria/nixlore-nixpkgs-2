From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlroots: set default to 0.16
Date: Sun, 27 Aug 2023 17:09:14 +0000
Message-ID: <245704.rc1306695727@nixpkgs.nixlore.dev>
In-Reply-To: <245704.rc1304594973@nixpkgs.nixlore.dev>
References: <245704@nixpkgs.nixlore.dev> <245704.rc1304594973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245704#discussion_r1306695727
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pywlroots/default.nix b/pkgs/development/python-modules/pywlroots/default.nix
> @@ -9,7 +9,7 @@
>  , pixman
>  , pythonOlder
>  , udev
> -, wlroots
> +, wlroots_0_15

This is a python package and needs to be modified `python-packages.nix`, wlroots_0_15 is not part of the python package set, needs to use 'pkgs.wlroots_0_15'

```
 pywlroots = callPackage ../development/python-modules/pywlroots {
    wlroots = pkgs.wlroots_0_15;
  };
```
