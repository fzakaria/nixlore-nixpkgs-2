From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: use unix socket for redis
Date: Sat, 25 Nov 2023 10:47:41 +0000
Message-ID: <117501.rc1404842797@nixpkgs.nixlore.dev>
In-Reply-To: <117501.rc1404841666@nixpkgs.nixlore.dev>
References: <117501@nixpkgs.nixlore.dev> <117501.rc1404841666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117501#discussion_r1404842797
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -394,14 +393,36 @@ in {
> [...]
> +
> +        enableUnixSocket = lib.mkOption {
> +          description = lib.mdDoc "Use Unix socket";
> +          type = lib.types.bool;
> +          default = true;
> +        };
> +
> +        nameSpace = lib.mkOption {

Before changes redis service, I used a custom database name. After the change, I would not want to reset the redis database for mastodon.
