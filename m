From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wstunnel: init
Date: Tue, 07 Mar 2023 09:19:08 +0000
Message-ID: <218545.rc1127570386@nixpkgs.nixlore.dev>
In-Reply-To: <218545.rc1127405299@nixpkgs.nixlore.dev>
References: <218545@nixpkgs.nixlore.dev> <218545.rc1127405299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218545#discussion_r1127570386
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wstunnel.nix b/nixos/modules/services/networking/wstunnel.nix
> @@ -0,0 +1,369 @@
> [...]
> +        in ''
> +          ${package}/bin/wstunnel \
> +            --server \
> +            ${optionalString (restrictTo != null)     "--restrictTo=${restrictTo}"} \
> +            ${optionalString (resolvedTlsCertificate != null) "--tlsCertificate=${escapeShellArg resolvedTlsCertificate}"} \
> +            ${optionalString (resolvedTlsKey != null)         "--tlsKey=${escapeShellArg resolvedTlsKey}"} \
> +            ${optionalString verboseLogging "--verbose"} \
> +            ${attrsToArgs extraArgs} \

not escaping isn't really an option without being very serious in the docs about no escaping happening and which substitution rules are applied. secrets aren't much of a concern since anything that's in a command line is by definition not secret, so applying env substitutions would be rather counterproductive. or there could be an option to add arguments that are explicitly not escaped (and documented to follow the systemd `Exec*` rules). that could also be added onto an escaped option if necessary at some point.
