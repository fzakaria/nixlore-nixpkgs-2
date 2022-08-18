From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/virtualisation/linode-image: init
Date: Thu, 18 Aug 2022 20:41:28 +0000
Message-ID: <155426.rc949581214@nixpkgs.nixlore.dev>
In-Reply-To: <155426.patch.7255cc30da0a@nixpkgs.nixlore.dev>
References: <155426@nixpkgs.nixlore.dev> <155426.patch.7255cc30da0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155426#discussion_r949581214
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/linode-config.nix b/nixos/modules/virtualisation/linode-config.nix
> @@ -0,0 +1,77 @@
> [...]
> +  };
> +
> +  ### Set networking config
> +  #
> +  networking = {
> +    usePredictableInterfaceNames = false;
> +    useDHCP = false;
> +    interfaces.eth0.useDHCP = true;

It looks like Linode expects IPv6 privacy extensions to be off by default (https://www.linode.com/docs/guides/manual-network-configuration/#static-vs-dynamic-addressing) so you might actually also want to add this:

```suggestion
    interfaces.eth0 = {
      useDHCP = true;
      tempAddress = "disabled";
    };
```
