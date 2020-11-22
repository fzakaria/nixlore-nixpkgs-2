From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: add settings option, deprecate extraConfig
Date: Sun, 22 Nov 2020 21:36:42 +0000
Message-ID: <89572.rc528408307@nixpkgs.nixlore.dev>
In-Reply-To: <89572.rc528355917@nixpkgs.nixlore.dev>
References: <89572@nixpkgs.nixlore.dev> <89572.rc528355917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89572#discussion_r528408307
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unbound.nix b/nixos/modules/services/networking/unbound.nix
> @@ -106,62 +88,150 @@ in
> [...]
> +        ${optionalString cfg.settings.remote-control.control-enable ''
> +          ${cfg.package}/bin/unbound-control-setup -d ${cfg.stateDir}
> +        ''}
>        '';
> 
>        restartTriggers = [
> -        confFile
> +        "/etc/unbound/unbound.conf"

@rissson specifically what happens, when running `nixos-rebuild`, is that a hash of the `systemd` unit file is taken from your current generation and compared against the hash from the `systemd` unit in the new generation. If the hashes are different, which they would be if the path of your configuration file (`confFile`) has changed, then `nixos` knows to restart/reload the unit in question. Hence a static string never accomplishes anything.
