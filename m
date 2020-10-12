From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dnsdist: use upstream systemd unit
Date: Mon, 12 Oct 2020 16:06:45 +0000
Message-ID: <100060.rc503395003@nixpkgs.nixlore.dev>
In-Reply-To: <100060.patch.f4ff303c3b86@nixpkgs.nixlore.dev>
References: <100060@nixpkgs.nixlore.dev> <100060.patch.f4ff303c3b86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100060#discussion_r503395003
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dnsdist.nix b/nixos/modules/services/networking/dnsdist.nix
> @@ -35,25 +35,17 @@ in {
> [...]
> +  config = mkIf cfg.enable {
> +    systemd.packages = [ pkgs.dnsdist ];
>  
> +    systemd.services.dnsdist = {
>        serviceConfig = {
> -        Restart="on-failure";
> -        RestartSec="1";
> +        wantedBy = [ "multi-user.target" ];

You made a mistake here: this should be in top-level, not `serviceConfig`.
It would be really useful to have nixos call `systemd-verify` or something to avoid this kind of issue.
