From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dnsdist: use upstream systemd unit
Date: Mon, 12 Oct 2020 16:17:42 +0000
Message-ID: <100060.rc503400956@nixpkgs.nixlore.dev>
In-Reply-To: <100060.rc503395003@nixpkgs.nixlore.dev>
References: <100060@nixpkgs.nixlore.dev> <100060.rc503395003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100060#discussion_r503400956
X-GitHub-Login: aanderse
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

Good catch. I'm left wondering why the service automatically started when I ran it locally, though... :thinking:
