From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gns3-server: init
Date: Sat, 02 Sep 2023 13:32:48 +0000
Message-ID: <252790.rc1313830558@nixpkgs.nixlore.dev>
In-Reply-To: <252790@nixpkgs.nixlore.dev>
References: <252790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252790#discussion_r1313830558
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/gns3.nix b/nixos/modules/services/networking/gns3.nix
> @@ -0,0 +1,272 @@
> [...]
> +      name = "gns3";
> +      group = "gns3";
> +      description = "GNS3 server user";
> +      isSystemUser = true;
> +      home = "/var/lib/gns3";
> +      extraGroups = lib.optional cfg.docker.enable "docker"
> +        ++ lib.optional cfg.libvirtd.enable "libvirtd"
> +        ++ lib.optional cfg.docker.enable "ubridge";

```suggestion
        ++ lib.optional cfg.ubridge.enable "ubridge";
```
