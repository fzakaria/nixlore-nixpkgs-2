From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Support XDG-conformant paths for internal Nix files
Date: Mon, 22 Nov 2021 22:19:56 +0000
Message-ID: <146515.rc754677451@nixpkgs.nixlore.dev>
In-Reply-To: <146515.patch.2ff1ea6c83dd@nixpkgs.nixlore.dev>
References: <146515@nixpkgs.nixlore.dev> <146515.patch.2ff1ea6c83dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146515#discussion_r754677451
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xquartz/default.nix b/pkgs/servers/x11/xquartz/default.nix
> @@ -38,7 +38,10 @@
>  
>  let
>    installer = writeScript "xquartz-install" ''
> -    NIX_LINK=$HOME/.nix-profile
> +    NIX_LINK="$HOME/.nix-profile"
> +    if ! [ -e "$NIX_LINK" ]; then
> +        NIX_LINK="''${XDG_DATA_HOME:-$HOME/.local/share}/nix/profile"

```suggestion
        NIX_LINK="''${XDG_STATE_HOME:-$HOME/.local/state}/nix/profile"
```
