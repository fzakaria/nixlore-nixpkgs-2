From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jool: add service for setting up SIIT/NAT64
Date: Sun, 02 Jul 2023 09:41:00 +0000
Message-ID: <240982.rc1249391260@nixpkgs.nixlore.dev>
In-Reply-To: <240982.patch.1f28c8defc11@nixpkgs.nixlore.dev>
References: <240982@nixpkgs.nixlore.dev> <240982.patch.1f28c8defc11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240982#discussion_r1249391260
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/jool.nix b/nixos/modules/services/networking/jool.nix
> @@ -0,0 +1,222 @@
> [...]
> +    instance = "default";
> +    framework = "netfilter";
> +    global.pool6 = "64:ff9b::/96";
> +  };
> +  defaultSiit = {
> +    instance = "default";
> +    framework = "netfilter";
> +  };

The better way to create defaults is to create explicit options in a submodule. This also allows to specify alternative values (e.g. iptables/netfilter enum), but also a description that is easily browsable.
