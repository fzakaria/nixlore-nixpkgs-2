From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: add settings option, deprecate extraConfig
Date: Sun, 22 Nov 2020 20:53:25 +0000
Message-ID: <89572.rc528402806@nixpkgs.nixlore.dev>
In-Reply-To: <89572.rc528354460@nixpkgs.nixlore.dev>
References: <89572@nixpkgs.nixlore.dev> <89572.rc528354460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89572#discussion_r528402806
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unbound.nix b/nixos/modules/services/networking/unbound.nix
> @@ -106,62 +88,150 @@ in
> [...]
> -    users.groups = lib.mkIf (cfg.localControlSocketPath != null) {
> +    users.groups = mkIf (cfg.group == "unbound") {
>        unbound = {};
>      };
> 
> -    networking.resolvconf.useLocalResolver = mkDefault true;
> +    networking = mkIf cfg.resolveLocalQueries {
> +      nameservers = [ "127.0.0.1" ] ++ (optional config.networking.enableIPv6 "::1");

Removed.
