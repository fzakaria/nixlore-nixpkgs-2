From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xserver module: Make user-provided config render after default config
Date: Sun, 07 Sep 2025 12:17:25 +0000
Message-ID: <127848.rc2328659640@nixpkgs.nixlore.dev>
In-Reply-To: <127848.patch.576f48b9da19@nixpkgs.nixlore.dev>
References: <127848@nixpkgs.nixlore.dev> <127848.patch.576f48b9da19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127848#discussion_r2328659640
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
> @@ -14,7 +14,10 @@
> [...]
> 
> -
> +- The setting [`services.xserver.config`](#opt-services.xserver.config) now has a changed order, so that if the user sets this option, their config is rendered _after_ NixOS's default Xorg config.
> +  This is because in `xorg.conf`, later sections have precedence, and we usually want the user section to take precedence (otherwise the user settings may be silently ignored, see example from [#127166](https://github.com/NixOS/nixpkgs/pull/127166)).
> +
> +  There may be unlikely user configurations that rely on the user config being overridden. If you have such a config, use `services.xserver.config = lib.mkBefore ...` on your config to invoke the old behaviour.
> 
>  - Create the first release note entry in this section!

It looks like you accidentally deleted the wrong line. You probably meant to keep the comment and remove the placeholder release note entry:
```suggestion
<!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->

- The setting [`services.xserver.config`](#opt-services.xserver.config) now has a changed order, so that if the user sets this option, their config is rendered _after_ NixOS's default Xorg config.
  This is because in `xorg.conf`, later sections have precedence, and we usually want the user section to take precedence (otherwise the user settings may be silently ignored, see example from [#127166](https://github.com/NixOS/nixpkgs/pull/127166)).

  There may be unlikely user configurations that rely on the user config being overridden. If you have such a config, use `services.xserver.config = lib.mkBefore ...` on your config to invoke the old behaviour.
```
