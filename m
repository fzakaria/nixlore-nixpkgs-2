From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lib/make-disk-image.nix: support content mode and ownership
Date: Fri, 04 Dec 2020 18:15:06 +0000
Message-ID: <104292.rc536287344@nixpkgs.nixlore.dev>
In-Reply-To: <104292.rc535431131@nixpkgs.nixlore.dev>
References: <104292@nixpkgs.nixlore.dev> <104292.rc535431131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104292#discussion_r536287344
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

`:group` appears to work correctly, but when I tried `chown root: test-file` it also changed the group of `test-file` to `root`.

TBH, I'm not sure we have to support other `chown`s that don't allow that syntax, but it feels to me like restricting our API surface to say “you're allowed to chown iff you set both user and group” wouldn't be a big problem in practice (as most of the time one would want to do both), and it might help avoiding unintuitive behavior?
