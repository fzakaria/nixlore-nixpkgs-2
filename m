From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lxc-container: enable udev-trigger for nested containers
Date: Thu, 12 Oct 2023 19:04:10 +0000
Message-ID: <260589.rc1357273160@nixpkgs.nixlore.dev>
In-Reply-To: <260589.patch.dbeeeb8e0651@nixpkgs.nixlore.dev>
References: <260589@nixpkgs.nixlore.dev> <260589.patch.dbeeeb8e0651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260589#discussion_r1357273160
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/lxc-container.nix b/nixos/modules/virtualisation/lxc-container.nix
> @@ -9,15 +9,16 @@ in {
> [...]
> -          Whether this LXC container will be running as a privileged container or not. If set to `true` then
> -          additional configuration will be applied to the `systemd` instance running within the container as
> -          recommended by [distrobuilder](https://linuxcontainers.org/distrobuilder/introduction/).
> -        '';
> -      };
> +      nestedContainer = lib.mkEnableOption (lib.mdDoc ''
> +        Whether this container is configured as a nested container. On LXD containers this is recommended
> +          for all containers and is enabled with `security.nesting = true`.

```suggestion
        for all containers and is enabled with `security.nesting = true`.
```

i think this spacing will render funny in the manual
