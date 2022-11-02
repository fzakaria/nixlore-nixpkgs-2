From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/transmission: add dhtBootstrapNodes option
Date: Wed, 02 Nov 2022 14:30:57 +0000
Message-ID: <199016.rc1011851990@nixpkgs.nixlore.dev>
In-Reply-To: <199016.patch.7c6139f5904f@nixpkgs.nixlore.dev>
References: <199016@nixpkgs.nixlore.dev> <199016.patch.7c6139f5904f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199016#discussion_r1011851990
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
> @@ -249,6 +249,29 @@ in
> [...]
> +          listOf (submodule {
> +            options = {
> +              host = mkOption { type = str; description = "Hostname or IP address."; };
> +              port = mkOption { type = port; description = "Port number."; };
> +            };
> +          });
> +        default = [ ];
> +        description = "List of nodes from which to bootstap into the DHT.";

The description should be wrapped by an `mdDoc` nowadays.
