From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/anbox: use mainline drivers when available
Date: Sat, 22 May 2021 22:42:55 +0000
Message-ID: <102341.rc637458743@nixpkgs.nixlore.dev>
In-Reply-To: <102341.patch.afb140e3123a@nixpkgs.nixlore.dev>
References: <102341@nixpkgs.nixlore.dev> <102341.patch.afb140e3123a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102341#discussion_r637458743
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/anbox.nix b/nixos/modules/virtualisation/anbox.nix
> @@ -6,6 +6,7 @@ let
>  
>    cfg = config.virtualisation.anbox;
>    kernelPackages = config.boot.kernelPackages;
> +  useAnboxModules = versionOlder kernelPackages.kernel.version "5.0";

```suggestion
  useAnboxModules = kernelPackages.kernelOlder "5.0";
```
