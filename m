From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: first-class PROXY protocol support
Date: Wed, 24 May 2023 15:20:39 +0000
Message-ID: <213510.rc1204375934@nixpkgs.nixlore.dev>
In-Reply-To: <213510.patch.69bb0f94dee2@nixpkgs.nixlore.dev>
References: <213510@nixpkgs.nixlore.dev> <213510.patch.69bb0f94dee2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213510#discussion_r1204375934
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -1061,6 +1119,32 @@ in
> [...]
> +
> +      {
> +        # The idea is to understand whether there is a virtual host with a listen configuration
> +        # that requires ACME configuration but has no HTTP listener which will make deterministically fail
> +        # this operation.
> +        # Options' priorities are the following at the moment:
> +        # listen (vhost) > defaultListen (server) > listenAddresses (vhost) > defaultListenAddresses (server)
> +        assertion =

I could imagine that this is rather expensive to evaluate. Is that true?
