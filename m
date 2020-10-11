From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dnsdist: use upstream systemd unit
Date: Sun, 11 Oct 2020 18:49:17 +0000
Message-ID: <100060.rc502951755@nixpkgs.nixlore.dev>
In-Reply-To: <100060.rc502941940@nixpkgs.nixlore.dev>
References: <100060@nixpkgs.nixlore.dev> <100060.rc502941940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100060#discussion_r502951755
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dnsdist.nix b/nixos/modules/services/networking/dnsdist.nix
> @@ -35,25 +35,16 @@ in {
>      };
>    };
>  
> -  config = mkIf config.services.dnsdist.enable {
> -    systemd.services.dnsdist = {
> -      description = "dnsdist load balancer";
> -      wantedBy = [ "multi-user.target" ];

I poked around a couple modules which use `systemd.packages` and noticed many add `WantedBy`. Is this a bug? Maybe someone like @jtojnar or @worldofpeace might know more about that... :thinking: 

Thanks for the tip!
