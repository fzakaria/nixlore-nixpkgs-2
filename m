From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add `upgradeFrom` option
Date: Fri, 21 Jul 2023 17:41:21 +0000
Message-ID: <237838.rc1270927903@nixpkgs.nixlore.dev>
In-Reply-To: <237838.patch.73f69a43198d@nixpkgs.nixlore.dev>
References: <237838@nixpkgs.nixlore.dev> <237838.patch.73f69a43198d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237838#discussion_r1270927903
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.md b/nixos/modules/services/databases/postgresql.md
> @@ -42,68 +42,51 @@ services.postgresql.dataDir = "/data/postgresql";
> [...]
>  NixOS places the state into {file}`/var/lib/postgresql/&lt;version&gt;` where each `version`
>  can be obtained like this:
>  ```
>  $ nix-instantiate --eval -A postgresql_13.psqlSchema
>  "13"
>  ```
> -For an upgrade, a script like this can be used to simplify the process:
> +For an upgrade, the `services.postgresql.upgradeFrom` option can be used:

Can you please do `[](#opt-services.postgresql.upgradeFrom)` here? That way, we have a direct link into the options manual.

Also, to make confusion even less likely, I'd suggest to explicitly state that this example shows an upgrade _from 13 to 15_.
