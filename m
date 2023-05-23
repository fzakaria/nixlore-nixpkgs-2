From: "snaar" <snaar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus-ipmi-exporter: allow AF_UNIX address family
Date: Tue, 23 May 2023 18:29:51 +0000
Message-ID: <233659.rc1202829670@nixpkgs.nixlore.dev>
In-Reply-To: <233659.patch.2c664e3a6540@nixpkgs.nixlore.dev>
References: <233659@nixpkgs.nixlore.dev> <233659.patch.2c664e3a6540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233659#discussion_r1202829670
X-GitHub-Login: snaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/ipmi.nix b/nixos/modules/services/monitoring/prometheus/exporters/ipmi.nix
> @@ -37,5 +37,6 @@ in {
>      ] ++ extraFlags);
>  
>      ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
> +    RestrictAddressFamilies = [ "AF_UNIX" ];

should that be "none" instead? i use ipmi over network for example, so in my case i'd need AF_INET too, so might as well just use "none"?
