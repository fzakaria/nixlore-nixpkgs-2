From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnudatalanguage: Init at 1.0.0
Date: Sun, 03 Oct 2021 18:23:17 +0000
Message-ID: <107056.rc720867415@nixpkgs.nixlore.dev>
In-Reply-To: <107056.patch.d80b0c01711f@nixpkgs.nixlore.dev>
References: <107056@nixpkgs.nixlore.dev> <107056.patch.d80b0c01711f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107056#discussion_r720867415
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/gnudatalanguage/default.nix b/pkgs/development/interpreters/gnudatalanguage/default.nix
> @@ -0,0 +1,164 @@
> [...]
> +, szip
> +# wxWidgets is preferred over X11 for this project but we only have it on Linux
> +# and Darwin. Also, we use the wxWidgets dependency here from the passthru of
> +# plplot.
> +, enableWX ? (stdenv.isLinux || stdenv.isDarwin)
> +# X11: OFF by default for platform consistency. Use X where WX is not available
> +, enableXWin ? (!stdenv.isLinux && !stdenv.isDarwin)
> +, xorg

Not used. You currently use the passthru of `plplot`.

```suggestion
```
