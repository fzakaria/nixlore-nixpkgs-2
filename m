From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xvfb-run: fix dead link
Date: Tue, 13 Jul 2021 10:40:00 +0000
Message-ID: <130081.rc668643142@nixpkgs.nixlore.dev>
In-Reply-To: <130081.patch.bda2396b3654@nixpkgs.nixlore.dev>
References: <130081@nixpkgs.nixlore.dev> <130081.patch.bda2396b3654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130081#discussion_r668643142
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/xvfb-run/default.nix b/pkgs/tools/misc/xvfb-run/default.nix
> @@ -3,8 +3,7 @@
>  let
>    xvfb-run = fetchurl {
>      name = "xvfb-run";
> -    # https://git.archlinux.org/svntogit/packages.git/?h=packages/xorg-server
> -    url = "https://git.archlinux.org/svntogit/packages.git/plain/trunk/xvfb-run?h=packages/xorg-server&id=9cb733cefa92af3fca608fb051d5251160c9bbff";
> +    url = "https://raw.githubusercontent.com/archlinux/svntogit-packages/d91437898649f9342c6582cc6f5e9eecef67b7e6/xorg-server/trunk/xvfb-run";

The `d914*` url doesn't match the current hash.

```suggestion
    url = "https://raw.githubusercontent.com/archlinux/svntogit-packages/a587e23ea036ab5be65f32b1fd0e641c50a7eb90/xorg-server/trunk/xvfb-run";
```

You can update the script in a separate commit if you like.

It's amazing how this file has scattered around the web. I couldn't find a better source. Perhaps we could set `https://github.com/archlinux/svntogit-packages/commits/master/xorg-server/trunk/xvfb-run` as the `meta.homepage`?
