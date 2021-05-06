From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/_6tunnel: init
Date: Thu, 06 May 2021 17:38:27 +0000
Message-ID: <121895.rc627635318@nixpkgs.nixlore.dev>
In-Reply-To: <121895.patch.9c152d48f997@nixpkgs.nixlore.dev>
References: <121895@nixpkgs.nixlore.dev> <121895.patch.9c152d48f997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121895#discussion_r627635318
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/6tunnel.nix b/nixos/modules/services/networking/6tunnel.nix
> @@ -0,0 +1,112 @@
> [...]
> +        { port = 8080; remoteHost = "192.168.0.2"; remotePort = 80; }
> +        { port = 443; remoteHost = "www.example.com"; }
> +        { port = 8053; remoteHost = "dynamicip.example.com"; restart = "1h"; }
> +      ];
> +    };
> +
> +    openFirewall = mkOption {
> +      default = true;

```suggestion
      default = false;
```
Almost no service has this on `true` by default and we shouldn't confuse the users.
