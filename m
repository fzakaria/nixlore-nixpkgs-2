From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xserver module: Make user-provided config render after default config
Date: Wed, 15 Dec 2021 15:40:12 +0000
Message-ID: <127848.rc769746449@nixpkgs.nixlore.dev>
In-Reply-To: <127848.patch.16986d4ed786@nixpkgs.nixlore.dev>
References: <127848@nixpkgs.nixlore.dev> <127848.patch.16986d4ed786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127848#discussion_r769746449
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
> @@ -361,9 +361,13 @@ in
> [...]
> -          so you may want to use <literal>lib.mkAfter</literal> on this option
> -          to override NixOS's defaults.
> +          In Xorg configs the last config entries take precedence.
> +          The NixOS default config has a <literal>lib.mkOrder</literal>
> +          set so that if you just set this option without explicit order,
> +          your config will be rendered after the default config
> +          (thus overriding the default config).
> +          If you want your config to be rendered before the default conifg,

```suggestion
          If you want your config to be rendered before the default config,
```
