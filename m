From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pufferpanel: init
Date: Tue, 11 Apr 2023 11:49:27 +0000
Message-ID: <225274.rc1162694483@nixpkgs.nixlore.dev>
In-Reply-To: <225274.rc1161951357@nixpkgs.nixlore.dev>
References: <225274@nixpkgs.nixlore.dev> <225274.rc1161951357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225274#discussion_r1162694483
X-GitHub-Login: tie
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

> However, PufferPanel accepts a plaintext client secret in an environment variable.

I don’t think I understand what you want here. EnvironmentFile can load files with environment variables, but not files that contain actual values.

Assume we have a client secret `supersecretvalue` in `/run/secrets/pufferpanel-client-secret`. We want PufferPanel to run with `PUFFER_DAEMON_AUTH_CLIENTSECRET=supersecretvalue` environment variable. We can’t generate an EnvironmentFile with a secret, since that would end up in Nix store. So we have to load our secret from a file at runtime before PufferPanel starts. If we pass the path it via some `NIX_PUFFER_DAEMON_AUTH_CLIENTSECRET_FILE` variable, we won’t be able to read the file since it is likely owned by root and script runs as a dynamic user.

LoadCredential does exactly what we want here: systemd reads the contents of the given path and writes file in CREDENTIALS_DIRECTORY that we can read.
