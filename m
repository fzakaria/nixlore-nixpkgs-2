From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: run ExecStartPost as an unprivileged user
Date: Sat, 17 Oct 2020 19:04:05 +0000
Message-ID: <95294.rc506973706@nixpkgs.nixlore.dev>
In-Reply-To: <95294.rc506973116@nixpkgs.nixlore.dev>
References: <95294@nixpkgs.nixlore.dev> <95294.rc506973116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95294#discussion_r506973706
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -225,14 +225,15 @@ in
>            Contents of the <filename>recovery.conf</filename> file.
>          '';
>        };
> +
>        superUser = mkOption {
>          type = types.str;
> -        default= if versionAtLeast config.system.stateVersion "17.09" then "postgres" else "root";
> +        default = "postgres";

@edolstra thanks for your feedback. The migration path, while manual, is fairly trivial: https://nixos.org/manual/nixos/unstable/release-notes.html#sec-release-20.09

You should be able to add this to your configuration:
```
services.postgresql.dataDir = "/var/db/postgresql";
```

And run the following as your existing super user account before upgrading:
```
CREATE ROLE postgres LOGIN SUPERUSER;
```

The trade off of running `postgresql` entirely as an unprivileged user (added security, simplification of module, etc..) is having long time users add 1 line of configuration and imperatively run a single command. Certainly opinions can vary, but to *me* this is a fair trade off.

Please let me know if you think the release notes aren't sufficient, **or** if you continue to disagree with this change.
