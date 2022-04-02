From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] RFC: Disk quota module
Date: Sat, 02 Apr 2022 18:48:33 +0000
Message-ID: <166575.rc841107343@nixpkgs.nixlore.dev>
In-Reply-To: <166575.patch.61d6b238df95@nixpkgs.nixlore.dev>
References: <166575@nixpkgs.nixlore.dev> <166575.patch.61d6b238df95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166575#discussion_r841107343
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/quotas.nix b/nixos/modules/tasks/filesystems/quotas.nix
> @@ -0,0 +1,115 @@
> [...]
> +    };
> +  };
> +  config = mkIf (cfg.enable) {
> +    environment.systemPackages = [ pkgs.quota ];
> +    fileSystems = mapAttrs
> +      (name: fs: {
> +        options = [
> +          "defaults"

this doesn't belong here. if the user specifies other options they'll *still* get `defaults` added to their fs options, which is probably not what they wanted.
