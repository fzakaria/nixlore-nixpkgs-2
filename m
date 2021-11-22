From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Support XDG-conformant paths for internal Nix files
Date: Mon, 22 Nov 2021 22:10:22 +0000
Message-ID: <146515.rc754672390@nixpkgs.nixlore.dev>
In-Reply-To: <146515.patch.2ff1ea6c83dd@nixpkgs.nixlore.dev>
References: <146515@nixpkgs.nixlore.dev> <146515.patch.2ff1ea6c83dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146515#discussion_r754672390
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md
> @@ -296,8 +297,9 @@ For this to work fully, you must also have this script sourced when you are logg
>  
>  ```ShellSession
>  #!/bin/sh
> -if [ -d $HOME/.nix-profile/etc/profile.d ]; then
> -  for i in $HOME/.nix-profile/etc/profile.d/*.sh; do
> +XDG_DATA_HOME=${XDG_DATA_HOME:-$HOME/.local/share}
> +if [ -d $XDG_DATA_HOME/nix/profile/etc/profile.d ]; then
> +  for i in $XDG_DATA_HOME/nix/profile/etc/profile.d/*.sh; do

```suggestion
XDG_STATE_HOME=${XDG_STATE_HOME:-$HOME/.local/state}
if [ -d $XDG_STATE_HOME/nix/profile/etc/profile.d ]; then
  for i in $XDG_STATE_HOME/nix/profile/etc/profile.d/*.sh; do
```
