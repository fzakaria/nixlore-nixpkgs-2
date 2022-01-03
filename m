From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dhcpcd: fix !enablePrivSep build, nixos/dhcpcd: assert if dhcpcd would crash
Date: Mon, 03 Jan 2022 21:30:23 +0000
Message-ID: <151795.rc777713638@nixpkgs.nixlore.dev>
In-Reply-To: <151795.patch.831024e2b937@nixpkgs.nixlore.dev>
References: <151795@nixpkgs.nixlore.dev> <151795.patch.831024e2b937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151795#discussion_r777713638
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dhcpcd.nix b/nixos/modules/services/networking/dhcpcd.nix
> @@ -183,6 +183,19 @@ in
> [...]
> +      # see https://github.com/NixOS/nixpkgs/issues/151696
> +      assertion =
> +        dhcpcd.enablePrivSep
> +          -> elem config.environment.memoryAllocator.provider [ "libc" "scudo" ];
> +      message = ''
> +        dhcpcd with privilege separation is incompatible with chosen system malloc.
> +          Currently only the `libc` and `scudo` allocators are known to work.
> +          To use other allocators you must rebuild dhcpcd with `enablePrivSep = false`.

how about?

```suggestion
          To disable dhcpcd's privilege separation, overlay Nixpkgs and override dhcpcd to set `enablePrivSep = false`.
```
