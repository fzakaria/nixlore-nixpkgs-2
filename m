From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jool: add service for setting up SIIT/NAT64
Date: Sun, 02 Jul 2023 10:15:11 +0000
Message-ID: <240982.rc1249409364@nixpkgs.nixlore.dev>
In-Reply-To: <240982.rc1249393693@nixpkgs.nixlore.dev>
References: <240982@nixpkgs.nixlore.dev> <240982.rc1249393693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240982#discussion_r1249409364
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/jool.nix b/nixos/modules/services/networking/jool.nix
> @@ -0,0 +1,222 @@
> [...]
> +        translation on Linux.
> +
> +        Jool can perform stateless IP/ICMP translation (SIIT) or stateful
> +        NAT64, analogous to the IPv4 NAPT. Refer to the upstream
> +        [documentation](https://nicmx.github.io/Jool/en/intro-xlat.html) for
> +        the supported modes of translation and how to configure them.
> +      '';
> +    };

I admit it wasn't my initial intention, but on second thoughts It actually makes: if you just do `networking.jool.enable` it will install the kernel module and tools, so you can manually configure it.
It would also be useful for testing MAP-T, which is still unstable doesn't have a dedicated option.
