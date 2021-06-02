From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: Allow using lego's built-in web server
Date: Wed, 02 Jun 2021 00:45:18 +0000
Message-ID: <125256.rc643575196@nixpkgs.nixlore.dev>
In-Reply-To: <125256.patch.6fc18eb4199e@nixpkgs.nixlore.dev>
References: <125256@nixpkgs.nixlore.dev> <125256.patch.6fc18eb4199e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125256#discussion_r643575196
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -268,6 +269,8 @@ let
>              ${data.postRun}
>            fi
>          '');
> +      } // optionalAttrs (!useDns && data.webroot == null) {
> +        AmbientCapabilities = "CAP_NET_BIND_SERVICE";

Any idea, why you can set `--http.port` for Lego? Does ACME work on other ports than `80/tcp`? If so, this could be conditional on a (yet to create) port option being below 1024.
