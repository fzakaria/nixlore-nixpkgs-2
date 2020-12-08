From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lib/make-disk-image.nix: support content mode and ownership
Date: Tue, 08 Dec 2020 14:28:54 +0000
Message-ID: <104292.rc538433345@nixpkgs.nixlore.dev>
In-Reply-To: <104292.rc535431131@nixpkgs.nixlore.dev>
References: <104292@nixpkgs.nixlore.dev> <104292.rc535431131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104292#discussion_r538433345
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

That's totally possible too, if you think there's an actual use case for people setting only one of user/group — I'm not sure it'd bring much value and it expands the API we then have to maintain, but why not.
