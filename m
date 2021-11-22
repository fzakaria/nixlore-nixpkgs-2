From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Support XDG-conformant paths for internal Nix files
Date: Mon, 22 Nov 2021 22:11:12 +0000
Message-ID: <146515.rc754672858@nixpkgs.nixlore.dev>
In-Reply-To: <146515.patch.2ff1ea6c83dd@nixpkgs.nixlore.dev>
References: <146515@nixpkgs.nixlore.dev> <146515.patch.2ff1ea6c83dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146515#discussion_r754672858
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md
> @@ -315,9 +317,10 @@ Configuring GNU info is a little bit trickier than man pages. To work correctly,
> [...]
>      myProfile = writeText "my-profile" ''
> -      export PATH=$HOME/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/sbin:/bin:/usr/sbin:/usr/bin
> -      export MANPATH=$HOME/.nix-profile/share/man:/nix/var/nix/profiles/default/share/man:/usr/share/man
> -      export INFOPATH=$HOME/.nix-profile/share/info:/nix/var/nix/profiles/default/share/info:/usr/share/info
> +      XDG_DATA_HOME=${XDG_DATA_HOME:-$HOME/.local/share}
> +      export PATH=$XDG_DATA_HOME/nix/profile/bin:/nix/var/nix/profiles/default/bin:/sbin:/bin:/usr/sbin:/usr/bin
> +      export MANPATH=$XDG_DATA_HOME/nix/profile/share/man:/nix/var/nix/profiles/default/share/man:/usr/share/man
> +      export INFOPATH=$XDG_DATA_HOME/nix/profile/share/info:/nix/var/nix/profiles/default/share/info:/usr/share/info

```suggestion
      XDG_STATE_HOME=${XDG_STATE_HOME:-$HOME/.local/state}
      export PATH=$XDG_STATE_HOME/nix/profile/bin:/nix/var/nix/profiles/default/bin:/sbin:/bin:/usr/sbin:/usr/bin
      export MANPATH=$XDG_STATE_HOME/nix/profile/share/man:/nix/var/nix/profiles/default/share/man:/usr/share/man
      export INFOPATH=$XDG_STATE_HOME/nix/profile/share/info:/nix/var/nix/profiles/default/share/info:/usr/share/info
```
