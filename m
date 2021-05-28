From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/podman-dnsname: init
Date: Fri, 28 May 2021 09:50:26 +0000
Message-ID: <124589.rc641422142@nixpkgs.nixlore.dev>
In-Reply-To: <124589.patch.54f2f1e5f1c7@nixpkgs.nixlore.dev>
References: <124589@nixpkgs.nixlore.dev> <124589.patch.54f2f1e5f1c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124589#discussion_r641422142
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/podman-dnsname.nix b/nixos/modules/virtualisation/podman-dnsname.nix
> @@ -0,0 +1,46 @@
> [...]
> +        type = types.bool;
> +        default = false;
> +        description = ''
> +          Whether to enable DNS support via `cniPlugins.dnsname`.
> +        '';
> +      };
> +
> +      defaultNetwork.enable = mkOption {

The default `podman` network is currently the only network that has a declarative definition.
If other declarative definitions are added at some point, we could rename this.

`virtualisation.podman.dnsname.defaultNetwork.enable` -> 
`virtualisation.containers.networks.podman.dnsname.enable`
