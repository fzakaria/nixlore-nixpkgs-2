From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wstunnel: init
Date: Tue, 07 Mar 2023 09:31:58 +0000
Message-ID: <218545.rc1127585880@nixpkgs.nixlore.dev>
In-Reply-To: <218545.rc1127405299@nixpkgs.nixlore.dev>
References: <218545@nixpkgs.nixlore.dev> <218545.rc1127405299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218545#discussion_r1127585880
X-GitHub-Login: cyclic-pentane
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

Good point. I've added escapeSystemdExecArgs to attrsToArgs now.
