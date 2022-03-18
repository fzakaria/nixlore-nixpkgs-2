From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: add mastodon test
Date: Fri, 18 Mar 2022 15:21:54 +0000
Message-ID: <164715.rc830104838@nixpkgs.nixlore.dev>
In-Reply-To: <164715.patch.43ede7e794f1@nixpkgs.nixlore.dev>
References: <164715@nixpkgs.nixlore.dev> <164715.patch.43ede7e794f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164715#discussion_r830104838
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/mastodon.nix b/nixos/tests/web-apps/mastodon.nix
> @@ -0,0 +1,151 @@
> [...]
> +    ca = { pkgs, ... }: {
> +      networking = {
> +        interfaces.eth1 = {
> +          ipv4.addresses = [
> +            { address = "192.168.2.10"; prefixLength = 24; }
> +          ];
> +        };
> +        extraHosts = ''

I see this block used three times. Could you put it in the let section above and then `inherit extraHosts;` it?
