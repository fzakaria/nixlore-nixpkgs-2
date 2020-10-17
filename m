From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: run ExecStartPost as an unprivileged user
Date: Sat, 17 Oct 2020 19:08:15 +0000
Message-ID: <95294.rc506974075@nixpkgs.nixlore.dev>
In-Reply-To: <95294.rc506973116@nixpkgs.nixlore.dev>
References: <95294@nixpkgs.nixlore.dev> <95294.rc506973116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95294#discussion_r506974075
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

Further to this, while `stateVersion` is great and I appreciate that it exists, when `stateVersion` starts introducing lower security standards or code that isn't manageable I would argue that having long time users run a migration step or two (minimal effort) seems to be worthwhile, at least in my opinion.
