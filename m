From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/logrotate: switch `paths` option type from listOf to attrsOf
Date: Fri, 21 Aug 2020 02:32:08 +0000
Message-ID: <95809.rc474374098@nixpkgs.nixlore.dev>
In-Reply-To: <95809.rc474365281@nixpkgs.nixlore.dev>
References: <95809@nixpkgs.nixlore.dev> <95809.rc474365281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95809#discussion_r474374098
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/logrotate.nix b/nixos/modules/services/logging/logrotate.nix
> @@ -65,41 +106,63 @@ in
> [...]
> 
>    config = mkIf cfg.enable {
> -    systemd.services.logrotate = {
> -      description   = "Logrotate Service";
> -      wantedBy      = [ "multi-user.target" ];
> -      startAt       = "*-*-* *:05:00";
> +    assertions = mapAttrsToList (name: pathOpts:
> +      { assertion = pathOpts.user != null || pathOpts.group != null -> pathOpts.user != null && pathOpts.group != null;

Thanks.
