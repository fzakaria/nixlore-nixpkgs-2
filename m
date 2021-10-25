From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/heisenbridge: Init
Date: Mon, 25 Oct 2021 16:38:42 +0000
Message-ID: <142758.rc735776523@nixpkgs.nixlore.dev>
In-Reply-To: <142758.rc735175787@nixpkgs.nixlore.dev>
References: <142758@nixpkgs.nixlore.dev> <142758.rc735175787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142758#discussion_r735776523
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/heisenbridge.nix b/nixos/modules/services/misc/heisenbridge.nix
> @@ -0,0 +1,185 @@
> [...]
> +
> +        port = mkOption {
> +            type = types.port;
> +            description = "The port to listen on";
> +            default = 9898;
> +        };
> +
> +        needBindingCap = mkOption {

don't have any; other service by and large have an option for the port to bind to, and add the capability depending on whether the port is privileged or not; the one other we could find was matrix-appservice-irc. this is really more a case of personal preference for clarity in naming and to communicate what the option does, not why it exists.
