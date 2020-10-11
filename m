From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dnsdist: use upstream systemd unit
Date: Sun, 11 Oct 2020 17:15:54 +0000
Message-ID: <100060.rc502941940@nixpkgs.nixlore.dev>
In-Reply-To: <100060.patch.f4ff303c3b86@nixpkgs.nixlore.dev>
References: <100060@nixpkgs.nixlore.dev> <100060.patch.f4ff303c3b86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100060#discussion_r502941940
X-GitHub-Login: rnhmjoj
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

Looks like this is still needed. Even if the unit has `WantedBy=multi-user.target` it's not getting started.
I think it's due to the fact NixOS ignores the settings in the `[install]` section.
