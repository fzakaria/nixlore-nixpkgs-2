From: "Firstyear" <Firstyear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanidm: init at 1.1.0-alpha.8, add module
Date: Sat, 12 Feb 2022 23:26:10 +0000
Message-ID: <143134.rc805215666@nixpkgs.nixlore.dev>
In-Reply-To: <143134.rc803130053@nixpkgs.nixlore.dev>
References: <143134@nixpkgs.nixlore.dev> <143134.rc803130053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143134#discussion_r805215666
X-GitHub-Login: Firstyear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
> @@ -0,0 +1,335 @@
> [...]
> +            -c ${serverConfigFile} \
> +            -n ${cfg.ensureDomainName}
> +        '';
> +        User = "kanidm";
> +        Group = "kanidm";
> +
> +        AmbientCapabilities = "CAP_NET_BIND_SERVICE";
> +        CapabilityBoundingSet = "CAP_NET_BIND_SERVICE";

Because ports below 1024 are protected
