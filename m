From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jool: add service for setting up SIIT/NAT64
Date: Mon, 03 Jul 2023 13:56:36 +0000
Message-ID: <240982.rc1250931361@nixpkgs.nixlore.dev>
In-Reply-To: <240982.rc1249393693@nixpkgs.nixlore.dev>
References: <240982@nixpkgs.nixlore.dev> <240982.rc1249393693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240982#discussion_r1250931361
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

Multiple instances implemented. I did not add `enable` and `settings` options for each instance because it's not very useful and complicates the submodule structure. Each submodule directly contains the JSON options and the instances are all enabled. If you want to disable one you can just comment it out.
