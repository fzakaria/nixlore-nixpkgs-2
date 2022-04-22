From: "mattchrist" <mattchrist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/s3backer: init
Date: Fri, 22 Apr 2022 18:08:54 +0000
Message-ID: <169835.rc856465688@nixpkgs.nixlore.dev>
In-Reply-To: <169835.patch.b934e52be903@nixpkgs.nixlore.dev>
References: <169835@nixpkgs.nixlore.dev> <169835.patch.b934e52be903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169835#discussion_r856465688
X-GitHub-Login: mattchrist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/s3backer.nix b/nixos/modules/services/network-filesystems/s3backer.nix
> @@ -0,0 +1,97 @@
> [...]
> +      type = types.attrsOf (types.submodule mountOption);
> +      description = ''
> +        Configuration for s3backer mount points.
> +      '';
> +    };
> +  };
> +  config.systemd.services = mapAttrs' (name: mount:
> +    let options = [

I feel like there's a more idiomatic way to do this but I don't know what it is. I'd appreciate suggestions on how to improve this.
