From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanidm: init at 1.1.0-alpha.8, add module
Date: Sun, 01 May 2022 13:21:16 +0000
Message-ID: <143134.rc862474637@nixpkgs.nixlore.dev>
In-Reply-To: <143134.rc803130053@nixpkgs.nixlore.dev>
References: <143134@nixpkgs.nixlore.dev> <143134.rc803130053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143134#discussion_r862474637
X-GitHub-Login: erictapen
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

`PrivateUsers=true` was the culprit here, as it creates a user namespace and applies the CAP_NET_BIND_SERVICE only in that namespace. I disabled it for the service and introduced testing for the open ldap port in 46345ff70ed9e041d9f1c0cbd2edcddece4f5f83.
