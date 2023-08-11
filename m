From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi-rbw: 1.1.0 -> 1.2.0
Date: Fri, 11 Aug 2023 16:47:38 +0000
Message-ID: <248543.rc1291580668@nixpkgs.nixlore.dev>
In-Reply-To: <248543.patch.959b599227fd@nixpkgs.nixlore.dev>
References: <248543@nixpkgs.nixlore.dev> <248543.patch.959b599227fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248543#discussion_r1291580668
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rofi-rbw/default.nix b/pkgs/applications/misc/rofi-rbw/default.nix
> @@ -1,28 +1,71 @@
> [...]
> +, xclip ? null
> +, xdotool ? null
> +, rbw }:
> +
> +assert waylandSupport -> wl-clipboard != null;
> +assert waylandSupport -> wtype != null;
> +assert x11Support -> xclip != null;
> +assert x11Support -> xdotool != null;

I think it's unnecessary to have `null` default values. Also grouping values with their option seems to be the pattern.

```suggestion
, rbw

, waylandSupport ? false
, wl-clipboard
, wtype

, x11Support ? false
, xclip
, xdotool
}:
```
