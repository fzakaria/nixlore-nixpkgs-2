From: "c0deaddict" <c0deaddict@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nats: init
Date: Sat, 26 Jun 2021 19:33:00 +0000
Message-ID: <128189.rc659215174@nixpkgs.nixlore.dev>
In-Reply-To: <128189.rc659205971@nixpkgs.nixlore.dev>
References: <128189@nixpkgs.nixlore.dev> <128189.rc659205971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128189#discussion_r659215174
X-GitHub-Login: c0deaddict
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nats.nix b/nixos/tests/nats.nix
> @@ -0,0 +1,66 @@
> [...]
> +        inherit port;
> +        enable = true;
> +        host = "0.0.0.0";
> +        settings = {
> +          authorization = {
> +            users = [{
> +              user = username;
> +              inherit password;

Apparently yes, it does support [includes](https://docs.nats.io/nats-server/configuration#include-directive). Unfortunately:

> Includes must use relative paths, and are relative to the main configuration (the one specified via the -c option):

Bit of a strange restriction, that is a deal breaker for including auth from outside of the nix store.
