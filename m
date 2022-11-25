From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] services.postgresql: Allow configuration of user roles in ensureUser
Date: Fri, 25 Nov 2022 11:59:15 +0000
Message-ID: <200724.rc1032386944@nixpkgs.nixlore.dev>
In-Reply-To: <200724.patch.4e502a1c4d20@nixpkgs.nixlore.dev>
References: <200724@nixpkgs.nixlore.dev> <200724.patch.4e502a1c4d20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200724#discussion_r1032386944
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -380,12 +515,31 @@ in
> [...]
> +                      user.ensurePermissions
> +                    );
> +
> +                  filteredClauses = filterAttrs (name: value: value != null) user.ensureClauses;
> +
> +                  clauseSqlStatements = attrValues (mapAttrs (n: v: if v then n else "no${n}") filteredClauses);
> +
> +                  alterClause = role: ''$PSQL -tAc 'ALTER USER "${user.name}" WITH ${role}' '';

Is it possible to set all clauses in one `$PSQL` invocation?
It seems that that would save some latency, especially when you have multiple users and the connection isn't local and uses TLS.
