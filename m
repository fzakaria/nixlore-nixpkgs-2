From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gns3-server: init
Date: Thu, 19 Oct 2023 16:03:30 +0000
Message-ID: <252790.rc1365793826@nixpkgs.nixlore.dev>
In-Reply-To: <252790.patch.0db5959bd714@nixpkgs.nixlore.dev>
References: <252790@nixpkgs.nixlore.dev> <252790.patch.0db5959bd714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252790#discussion_r1365793826
X-GitHub-Login: h7x4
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

I assume this service is probably too complex to do `DynamicUser` (unless?)

Just to confirm, have you tried it out?
