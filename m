From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/user-groups: Add to $NIX_PROFILES paths
Date: Sun, 24 Sep 2023 21:52:58 +0000
Message-ID: <241518.rc1335250631@nixpkgs.nixlore.dev>
In-Reply-To: <241518.patch.bf383adf0ae1@nixpkgs.nixlore.dev>
References: <241518@nixpkgs.nixlore.dev> <241518.patch.bf383adf0ae1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241518#discussion_r1335250631
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -681,6 +681,7 @@ in {
>  
>      environment.profiles = [
>        "$HOME/.nix-profile"
> +      "\${XDG_STATE_HOME:-$HOME/.local/state}/nix/profile"

Weird that it has to be escaped with a \ but it's necessary, `''` did not work.

Line is generated ok

```
export NIX_PROFILES="/run/current-system/sw /nix/var/nix/profiles/default /etc/profiles/per-user/$USER ${XDG_STATE_HOME:-$HOME/.local/state}/nix/profile $HOME/.nix-profile"
```
