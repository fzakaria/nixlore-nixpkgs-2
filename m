From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/_6tunnel: init
Date: Thu, 06 May 2021 17:41:36 +0000
Message-ID: <121895.rc627637900@nixpkgs.nixlore.dev>
In-Reply-To: <121895.patch.b62f6a18f6cd@nixpkgs.nixlore.dev>
References: <121895@nixpkgs.nixlore.dev> <121895.patch.b62f6a18f6cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121895#discussion_r627637900
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/6tunnel.nix b/nixos/tests/6tunnel.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +    client = { ... }: {
> +      networking.enableIPv6 = false;
> +    };
> +
> +    tunnel = { ... }: {
> +      services._6tunnel.tunnels = [
> +        { port = 80; remoteHost = "webhost"; }

```suggestion
        # to check if CAP_NET_BIND_SERVICE works
        { port = 80; remoteHost = "webhost"; }
```
