From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/listmonk: init module
Date: Sun, 04 Sep 2022 12:41:31 +0000
Message-ID: <188949.rc962307653@nixpkgs.nixlore.dev>
In-Reply-To: <188949.patch.6b891f4788a3@nixpkgs.nixlore.dev>
References: <188949@nixpkgs.nixlore.dev> <188949.patch.6b891f4788a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188949#discussion_r962307653
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/listmonk.nix b/nixos/modules/services/mail/listmonk.nix
> @@ -0,0 +1,212 @@
> [...]
> +        });
> +
> +        description = lib.mdDoc "Dynamic settings in the PostgreSQL database, set by a SQL script, see <https://github.com/knadh/listmonk/blob/master/schema.sql#L177-L230> for details.";
> +      };
> +      secretFile = mkOption {
> +        type = types.nullOr types.str;
> +        default = null;
> +        description = lib.mdDoc "Secret file loaded as an environment file, read <https://listmonk.app/docs/configuration/#environment-variables> for details.";

```suggestion
        description = lib.mdDoc "A file containing secrets as environment variables. See <https://listmonk.app/docs/configuration/#environment-variables> for details on supported values.";
```
We should avoid any terminology that implies we are using `EnvironmentFile` so we don't propagate any misunderstanding that `EnvironmentFile` is either safe or suitable for secrets.

Unfortunately I can't recommend this PR adopt `LoadCredential` because currently it doesn't support `ExecStartPre`.

See https://github.com/NixOS/nixpkgs/pull/150771#discussion_r901022732 for previous comments I have made on this topic.
