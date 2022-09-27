From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/wireguard: add option to set firewall mark and mtu
Date: Tue, 27 Sep 2022 15:14:00 +0000
Message-ID: <189176.rc981379888@nixpkgs.nixlore.dev>
In-Reply-To: <189176.patch.eb49174f7b3e@nixpkgs.nixlore.dev>
References: <189176@nixpkgs.nixlore.dev> <189176.patch.eb49174f7b3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189176#discussion_r981379888
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -398,6 +428,7 @@ let
>  
>            ${ipPreMove} link add dev "${name}" type wireguard
>            ${optionalString (values.interfaceNamespace != null && values.interfaceNamespace != values.socketNamespace) ''${ipPreMove} link set "${name}" netns "${ns}"''}
> +          ${optionalString (values.mtu != null) ''${ipPreMove} link set "${name}" mtu "${toString values.mtu}"''}

```suggestion
          ${optionalString (values.mtu != null) ''${ipPreMove} link set "${name}" mtu ${toString values.mtu}''}
```
