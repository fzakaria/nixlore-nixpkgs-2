From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lib/make-disk-image.nix: support content mode and ownership
Date: Thu, 03 Dec 2020 17:20:31 +0000
Message-ID: <104292.rc535431131@nixpkgs.nixlore.dev>
In-Reply-To: <104292.patch.6f21ae7a626c@nixpkgs.nixlore.dev>
References: <104292@nixpkgs.nixlore.dev> <104292.patch.6f21ae7a626c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104292#discussion_r535431131
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
> @@ -284,6 +297,21 @@ in pkgs.vmTools.runInLinuxVM (
> [...]
> +      groups_=(${concatStringsSep " " groups})
> +      for ((i = 0; i < ''${#targets_[@]}; i++)); do
> +        target="''${targets_[$i]}"
> +        user="''${users_[$i]}"
> +        group="''${groups_[$i]}"
> +        if [ -n "$user$group" ]; then
> +          # We have to nixos-enter since we need to use the user and group of the VM
> +          nixos-enter --root $mountPoint -- chown -R "$user:$group" "$target"

Looks to me like this will behave unexpectedly if in particular only `user` is specified. Maybe add an assert to prevent cases where only one of user/group is being set?
