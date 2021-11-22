From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Support XDG-conformant paths for internal Nix files
Date: Mon, 22 Nov 2021 22:13:28 +0000
Message-ID: <146515.rc754674018@nixpkgs.nixlore.dev>
In-Reply-To: <146515.patch.2ff1ea6c83dd@nixpkgs.nixlore.dev>
References: <146515@nixpkgs.nixlore.dev> <146515.patch.2ff1ea6c83dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146515#discussion_r754674018
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/sources.chapter.md b/nixos/doc/manual/development/sources.chapter.md
> @@ -63,15 +63,16 @@ need to tell `nixos-rebuild` about them using the `-I` flag:
> [...]
>  `nix-env -f
>    /my/sources/nixpkgs`, or change the default by adding a symlink in
> -`~/.nix-defexpr`:
> +`$XDG_DATA_HOME/nix/defexpr` (or the legacy `~/.nix-defexpr`):
>  
>  ```ShellSession
> -$ ln -s /my/sources/nixpkgs ~/.nix-defexpr/nixpkgs
> +$ ln -s /my/sources/nixpkgs "$XDG_DATA_HOME/nix/defexpr"

```suggestion
$ ln -s /my/sources/nixpkgs "$XDG_STATE_HOME/nix/defexpr"
```
