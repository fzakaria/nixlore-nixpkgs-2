From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/flake: set up NIX_PATH and system flake registry automatically
Date: Sat, 21 Oct 2023 10:31:20 +0000
Message-ID: <254405.rc1367706344@nixpkgs.nixlore.dev>
In-Reply-To: <254405.r1691231423@nixpkgs.nixlore.dev>
References: <254405@nixpkgs.nixlore.dev> <254405.r1691231423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254405#discussion_r1367706344
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -324,74 +324,152 @@ in
> [...]
> +      setNixPath = mkOption {
> +        type = types.bool;
> +
> +        default = cfg.flake.source != null;
> +        defaultText = "config.nixpkgs.flake.source != null";
> +
> +        description = mdDoc ''
> +          Whether to create `/etc/nix/inputs/nixpkgs` as a symlink to the store path of the nixpkgs

`/etc/nix/inputs` does not seem to be the right place for this. I see the idea behind it, but then this should be used and established more broadly as a pattern. I can imagine a design where is some standard locations like XDG a user can easily see and access symlinks to inputs sources, assisting a way to keep those sources around via GC. But including such a concept here means it would be unique to NixOS, but less accessible on other systems.

Another possibility is to place it into the system derivation such that it will be in /run/current-system or /nix/var/nix/profiles/system. Etc is more stateful.

A possibility is to use `/nix/var/nix/profiles`?
