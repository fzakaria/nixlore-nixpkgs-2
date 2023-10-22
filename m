From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/flake: set up NIX_PATH and system flake registry automatically
Date: Sun, 22 Oct 2023 06:02:37 +0000
Message-ID: <254405.rc1367843297@nixpkgs.nixlore.dev>
In-Reply-To: <254405.rc1367706344@nixpkgs.nixlore.dev>
References: <254405@nixpkgs.nixlore.dev> <254405.rc1367706344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254405#discussion_r1367843297
X-GitHub-Login: lf-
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

We can definitely do that. Putting a `/run/current-system/inputs/*` path in there feels pretty reasonable and even quite nice in interactive use cases. But this is also somewhat revelatory of this change being better suited to a different structure, possibly .

It might be named, like, `system.inputs` or something? I am perusing `system/activation/top-level.nix` right now and it looks like to do this cleanly, we would have to do something somewhat similar to what bootspecs did; that is, poking at the system builder.

My feeling with this whole affair is that "nixos including a pinned nixpkgs version by nixos mechanisms" *is* a nixos only thing. It's not really obvious to me how you would do similar things on not-nixos; that is, setting `<nixpkgs>` to a nixpkgs path defined in a flake, with the tools we have, without some kind of weird script.
