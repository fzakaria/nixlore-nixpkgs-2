From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanidm: init at 1.1.0-alpha.8, add module
Date: Wed, 09 Feb 2022 22:08:45 +0000
Message-ID: <143134.rc803130053@nixpkgs.nixlore.dev>
In-Reply-To: <143134.patch.305573f8a6c9@nixpkgs.nixlore.dev>
References: <143134@nixpkgs.nixlore.dev> <143134.patch.305573f8a6c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143134#discussion_r803130053
X-GitHub-Login: mweinelt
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

> Could not bind to ldap server address [::1]:636 -> 13, kind: PermissionDenied, message: "Permission denied" }

Not sure why yet.
