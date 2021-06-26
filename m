From: "c0deaddict" <c0deaddict@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nats: init
Date: Sat, 26 Jun 2021 19:11:05 +0000
Message-ID: <128189.rc659213171@nixpkgs.nixlore.dev>
In-Reply-To: <128189.rc659205971@nixpkgs.nixlore.dev>
References: <128189@nixpkgs.nixlore.dev> <128189.rc659205971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128189#discussion_r659213171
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

Nats supports [bcrypted passwords](https://docs.nats.io/nats-server/configuration/securing_nats/auth_intro/username_password#bcrypted-passwords) in this field as well as plain text. How sensitive it is depends on the [permissions](https://docs.nats.io/nats-server/configuration/securing_nats/authorization) of the user. Besides basic username/password authentication Nats also supports [client TLS certificates](https://docs.nats.io/nats-server/configuration/securing_nats/auth_intro/tls_mutual_auth) or [NKeys which is based on Ed25519](https://docs.nats.io/nats-server/configuration/securing_nats/auth_intro/nkey_auth). I don't have any experience with these last two options, but it should be configurable with the generic settings JSON.
