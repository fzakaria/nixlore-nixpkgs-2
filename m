From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amazonImageZfs: init
Date: Thu, 10 Dec 2020 17:07:38 +0000
Message-ID: <106574.rc540343674@nixpkgs.nixlore.dev>
In-Reply-To: <106574.patch.bd38b059eae0@nixpkgs.nixlore.dev>
References: <106574@nixpkgs.nixlore.dev> <106574.patch.bd38b059eae0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106574#discussion_r540343674
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/scripts/ec2/amazon-image-zfs.nix b/nixos/maintainers/scripts/ec2/amazon-image-zfs.nix
> @@ -0,0 +1,25 @@
> [...]
> +      "device" = "tank/local/nix";
> +      "fsType" = "zfs";
> +    };
> +    "/var" = {
> +      "device" = "tank/system/var";
> +      "fsType" = "zfs";
> +    };
> +  };

This is a bit weird, it is embedding this config with the idea that it matches `make-zfs-image`'s default datasets:

```

  datasets ? {
    "system/root".mount = "/";
    "system/var".mount = "/var";
    "local/nix".mount = "/nix";
    "user/home".mount = "/home";
  }
```
