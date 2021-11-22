From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Support XDG-conformant paths for internal Nix files
Date: Mon, 22 Nov 2021 22:18:13 +0000
Message-ID: <146515.rc754676573@nixpkgs.nixlore.dev>
In-Reply-To: <146515.patch.fb9ee158db8e@nixpkgs.nixlore.dev>
References: <146515@nixpkgs.nixlore.dev> <146515.patch.fb9ee158db8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146515#discussion_r754676573
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/with-packages-wrapper.nix b/pkgs/development/haskell-modules/with-packages-wrapper.nix
> @@ -26,8 +26,8 @@ assert lib.versionOlder "6.12" ghc.version || ghc.isGhcjs || ghc.isHaLVM;
>  # A good way to import the environment set by the wrapper below into
>  # your shell is to add the following snippet to your ~/.bashrc:
>  #
> -#   if [ -e ~/.nix-profile/bin/ghc ]; then
> -#     eval $(grep export ~/.nix-profile/bin/ghc)
> +#   if [ -e $XDG_DATA_HOME/nix/profile/bin/ghc ]; then
> +#     eval $(grep export $XDG_DATA_HOME/nix/profile/bin/ghc)

```suggestion
#   if [ -e $XDG_STATE_HOME/nix/profile/bin/ghc ]; then
#     eval $(grep export $XDG_STATE_HOME/nix/profile/bin/ghc)
```
