From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pufferpanel: init
Date: Wed, 12 Apr 2023 02:07:37 +0000
Message-ID: <225274.rc1163490761@nixpkgs.nixlore.dev>
In-Reply-To: <225274.rc1161951357@nixpkgs.nixlore.dev>
References: <225274@nixpkgs.nixlore.dev> <225274.rc1161951357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225274#discussion_r1163490761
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

EnvironmentFile reads the environment variables from a text file, LoadCredentials copies a text file so that a service script can read it.

With EnvironmentFile, user would have to use the following file:
```
PUFFER_DAEMON_AUTH_CLIENTSECRET=supersecret
```

With LoadCredentials, it’s just a plain text file that get’s read into `PUFFER_DAEMON_AUTH_CLIENTSECRET` environment variable in script.
```
supersecret
```

I think that using EnvironmentFile for `clientSecretFile` would feel really awkward since we’d have to either
- document that the file for `clientSecretFile` has a specific format and should set a particular environment variable,
- or remove `clientSecretFile` option and document that a particular environment variable should be set using `environmentFiles`.

Note that client secret is the only secret that makes sense in a standalone PufferPanel daemon configuration (aside from Docker credentials, but that already can and should be configured using `environmentFiles`).

For example, see https://github.com/tie-infra/nix-config/blob/7f6d7e636b49b86826a0b8b4d047f5659ca55193/systems/kazuma/pufferpanel.nix#L7-L22. Here, `./pufferpanel-client-secret.age` contains an encrypted `supersecret` string.
