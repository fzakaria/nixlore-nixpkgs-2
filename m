From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pufferpanel: init
Date: Tue, 11 Apr 2023 19:28:09 +0000
Message-ID: <225274.rc1163237505@nixpkgs.nixlore.dev>
In-Reply-To: <225274.rc1161951357@nixpkgs.nixlore.dev>
References: <225274@nixpkgs.nixlore.dev> <225274.rc1161951357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225274#discussion_r1163237505
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pufferpanel.nix b/nixos/modules/services/misc/pufferpanel.nix
> @@ -0,0 +1,401 @@
> [...]
> +      path = cfg.extraPackages;
> +      environment = cfg.environment // compatEnv // options;
> +
> +      script = ''
> +        ${lib.concatLines (lib.mapAttrsToList (name: _: ''
> +          read -r ${name} <"$CREDENTIALS_DIRECTORY"/${name}
> +          export ${name}
> +        '') secrets)}

> If we pass the path it via some `NIX_PUFFER_DAEMON_AUTH_CLIENTSECRET_FILE` variable, we won’t be able to read the file since it is likely owned by root and script runs as a dynamic user.

EnvironmentFile gets read by systemd itself, so that should work.
