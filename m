From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: use unix socket for redis
Date: Sun, 26 Nov 2023 13:51:34 +0000
Message-ID: <117501.rc1405404076@nixpkgs.nixlore.dev>
In-Reply-To: <117501.rc1404841666@nixpkgs.nixlore.dev>
References: <117501@nixpkgs.nixlore.dev> <117501.rc1404841666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117501#discussion_r1405404076
X-GitHub-Login: erictapen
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

So this is a change that only makes sense for you for your specific personal setup? That's not how this works...
