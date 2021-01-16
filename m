From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot: add lua support
Date: Sat, 16 Jan 2021 18:56:17 +0000
Message-ID: <109551.rc559004718@nixpkgs.nixlore.dev>
In-Reply-To: <109551.patch.210cea33c8f7@nixpkgs.nixlore.dev>
References: <109551@nixpkgs.nixlore.dev> <109551.patch.210cea33c8f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109551#discussion_r559004718
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/dovecot/default.nix b/pkgs/servers/mail/dovecot/default.nix
> @@ -44,6 +47,11 @@ stdenv.mkDerivation rec {
> [...]
>      # The symlinking needs to be done in NixOS.
>      ./2.3.x-module_dir.patch
> +    # This fixes the build of the lua module, remove when it's included in a relase
> +    (fetchpatch {
> +      url = "https://github.com/dovecot/core/commit/2dac24558091c673e5918568d9958f6d8f261fc5.patch";
> +      sha256 = "05hglw36imq4858055a48j0gnwm85g8z6kdckjghsm69bc97y5n2";
> +    })
>    ];

```suggestion
  ] ++ lib.optionals withLua [
    # This fixes the build of the lua module, remove when it's included in a relase
    (fetchpatch {
      url = "https://github.com/dovecot/core/commit/2dac24558091c673e5918568d9958f6d8f261fc5.patch";
      sha256 = "05hglw36imq4858055a48j0gnwm85g8z6kdckjghsm69bc97y5n2";
    })
  ];
```
