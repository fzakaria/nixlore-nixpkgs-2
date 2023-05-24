From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: first-class PROXY protocol support
Date: Wed, 24 May 2023 15:30:17 +0000
Message-ID: <213510.rc1204396969@nixpkgs.nixlore.dev>
In-Reply-To: <213510.rc1204375934@nixpkgs.nixlore.dev>
References: <213510@nixpkgs.nixlore.dev> <213510.rc1204375934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213510#discussion_r1204396969
X-GitHub-Login: RaitoBezarius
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

it's bounded by `O(vhosts × max(vhost listeners) + default listeners)` I'd say?

Because `vhost listeners` / `default listeners` are usually are a constant, it's mostly linear in the amount of vhosts you have.

Shouldn't be super super super expensive but I could be proven wrong.
