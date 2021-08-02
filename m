From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/opensnitch: Add module for opensnitch
Date: Mon, 02 Aug 2021 12:46:19 +0000
Message-ID: <132319.rc680940409@nixpkgs.nixlore.dev>
In-Reply-To: <132319.patch.94f775024eec@nixpkgs.nixlore.dev>
References: <132319@nixpkgs.nixlore.dev> <132319.patch.94f775024eec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132319#discussion_r680940409
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/opensnitch.nix b/nixos/modules/services/security/opensnitch.nix
> @@ -0,0 +1,174 @@
> [...]
> +        preStart = ''
> +          mkdir -p /etc/opensnitchd/rules
> +          chown root:root /etc/opensnitchd
> +          chmod 700 /etc/opensnitchd
> +          # mkdir -p /run/opensnitch
> +        '';
> +        path = [ iptables ];
> +        # For some reason there is a problem with specifying /run for the socket file...

Might be worth throwing the question to upstream.
