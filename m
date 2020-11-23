From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: add settings option, deprecate extraConfig
Date: Mon, 23 Nov 2020 00:09:47 +0000
Message-ID: <89572.rc528427370@nixpkgs.nixlore.dev>
In-Reply-To: <89572.rc528355917@nixpkgs.nixlore.dev>
References: <89572@nixpkgs.nixlore.dev> <89572.rc528355917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89572#discussion_r528427370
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

I'll ping @flokli on this one... maybe this is another reminder that the two of us need to meet up and talk about this again.
