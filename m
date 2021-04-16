From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/containers: make kernel assertion lenient
Date: Fri, 16 Apr 2021 07:55:25 +0000
Message-ID: <119595.rc614637165@nixpkgs.nixlore.dev>
In-Reply-To: <119595.patch.14120fa1924c@nixpkgs.nixlore.dev>
References: <119595@nixpkgs.nixlore.dev> <119595.patch.14120fa1924c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119595#discussion_r614637165
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
> @@ -272,7 +272,17 @@ let
> [...]
> +  # error-out at runtime.
> +  #
> +  # [1]: https://github.com/NixOS/nixpkgs/issues/38509#issuecomment-817200996
> +  kernelVersion =
> +    if lib.hasAttrByPath ["boot" "kernelPackages" "kernel" "version"] config then
> +      config.boot.kernelPackages.kernel.version
> +    else
> +      null;

Perhaps I'm missing why this wouldn't work, but couldn't you just say 
```suggestion
  kernelVersion = config.boot.kernelPackages.kernel.version or null;
```
