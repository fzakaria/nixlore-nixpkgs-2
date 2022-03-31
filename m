From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] initrd: Opt-in bare bones systemd-based initrd
Date: Thu, 31 Mar 2022 12:54:25 +0000
Message-ID: <164943.rc839571100@nixpkgs.nixlore.dev>
In-Reply-To: <164943.patch.7ebb4ebe404a@nixpkgs.nixlore.dev>
References: <164943@nixpkgs.nixlore.dev> <164943.patch.7ebb4ebe404a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164943#discussion_r839571100
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -0,0 +1,376 @@
> [...]
> +
> +    objects = mkOption {
> +      description = "List of objects to include in the initrd, and their symlinks";
> +      example = literalExpression ''
> +        [ { object = "''${systemd}/lib/systemd/systemd"; symlink = "/init"; } ]
> +      '';
> +      visible = false;
> +      type = types.listOf (types.submodule {

Please use `attrsOf` instead of putting the key in an option. That way, overriding is possible.

`symlink` is a key, but its name suggests that an alternative method of inclusion might be possible, such as coping perhaps? However, that will still involve a path in the initrd, which is therefore also a functional key. This is only more reason to use `attrsOf` for the path, so you don't have to write custom logic to deal with that.

I suppose another method of inclusion is "just add it only to the store", which is generally _not_ a valid thing to do. Instead we ought to gather the store contents automatically. It's ok to provide an escape hatch, but that shouldn't influence the general design too much. It could be a separate option, just like we have one for the regular store (`system.extraDependencies`).

Perhaps this could be modeled after `environment.etc`? It doesn't have to implement all its features, because it doesn't need to and its implementation can/should be simpler. A familiar interface is always nice.
