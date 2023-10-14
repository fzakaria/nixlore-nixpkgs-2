From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/prosody: rewrite module
Date: Sat, 14 Oct 2023 06:47:37 +0000
Message-ID: <260006.rc1359203867@nixpkgs.nixlore.dev>
In-Reply-To: <260006.patch.e6de61b2fbc3@nixpkgs.nixlore.dev>
References: <260006@nixpkgs.nixlore.dev> <260006.patch.e6de61b2fbc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260006#discussion_r1359203867
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
> @@ -1,887 +1,675 @@
> [...]
> -      description = lib.mdDoc "Send a message to users when they log in";
> +    environmentFile = mkOption {
> +      type = with types; nullOr path;
> +      default = null;
> +      description = mdDoc ''
> +        File which may contain secrets in the format of an EnvironmentFile as described
> +        by systemd.exec(5). The key for each secret must have a prefix of `ENV_` to be
> +        utilized by the Prosody configuration file.

I'm not 100% clear if the env var defined in this file must be ENV_FOO as well, or if FOO here would be used by ENV_FOO in the prosody config. I assume it's the later, in whch case this could be reworded like this or something similar?

```suggestion
        by systemd.exec(5). Variables here can be used in the Prosody configuration
        file by prefixing the environment variable name with `ENV_` in the configuration.
```
