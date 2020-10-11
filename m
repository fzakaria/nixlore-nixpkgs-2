From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dnsdist: use upstream systemd unit
Date: Sun, 11 Oct 2020 08:19:49 +0000
Message-ID: <100060.rc502883080@nixpkgs.nixlore.dev>
In-Reply-To: <100060.patch.f4ff303c3b86@nixpkgs.nixlore.dev>
References: <100060@nixpkgs.nixlore.dev> <100060.patch.f4ff303c3b86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100060#discussion_r502883080
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dnsdist.nix b/nixos/modules/services/networking/dnsdist.nix
> @@ -35,25 +35,18 @@ in {
> [...]
> -        AmbientCapabilities="CAP_NET_BIND_SERVICE";
> -        CapabilityBoundingSet="CAP_NET_BIND_SERVICE";
> -        ExecStart = "${pkgs.dnsdist}/bin/dnsdist --supervised --disable-syslog --config ${configFile}";
> -        ProtectHome=true;
> -        RestrictAddressFamilies="AF_UNIX AF_INET AF_INET6";
> -        LimitNOFILE="16384";
> -        TasksMax="8192";
> +        AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" "CAP_SETGID" "CAP_SETUID" ];

The upstream [unit](https://github.com/PowerDNS/pdns/blob/master/pdns/dnsdistdist/dnsdist.service.in) doesn't list`CAP_SETGID` and `CAP_SETUID`. Are they needed?
