From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gns3-server: init
Date: Thu, 09 Nov 2023 13:35:19 +0000
Message-ID: <252790.rc1388010034@nixpkgs.nixlore.dev>
In-Reply-To: <252790.rc1365793826@nixpkgs.nixlore.dev>
References: <252790@nixpkgs.nixlore.dev> <252790.rc1365793826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252790#discussion_r1388010034
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/gns3-server.nix b/nixos/modules/services/networking/gns3-server.nix
> @@ -0,0 +1,267 @@
> [...]
> +      isSystemUser = true;
> +      home = "/var/lib/gns3";
> +      extraGroups = lib.optional flags.enableDocker "docker"
> +        ++ lib.optional flags.enableLibvirtd "libvirtd"
> +        ++ lib.optional cfg.ubridge.enable "ubridge";
> +    };
> +
> +    users.groups.gns3 = { };

I did not use DynamicUser because I was unsure it would be "safe to use" with a stateful service like GNS3 server. But after using it for a few hours, it seems to be working normally.

So as suggested, I enabled DynamicUser on the service, and removed the gns3 user/group to use the SupplementaryGroups property instead.

Many thanks for the review! @h7x4
