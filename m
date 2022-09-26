From: "robx" <robx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Postgrest Service
Date: Mon, 26 Sep 2022 19:08:52 +0000
Message-ID: <191201.rc980404205@nixpkgs.nixlore.dev>
In-Reply-To: <191201.rc972828483@nixpkgs.nixlore.dev>
References: <191201@nixpkgs.nixlore.dev> <191201.rc972828483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191201#discussion_r980404205
X-GitHub-Login: robx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/postgrest.nix b/nixos/modules/services/networking/postgrest.nix
> @@ -0,0 +1,103 @@
> [...]
> +    postgresPassword = mkOption {
> +      type = types.string;
> +      default = "";
> +      example = "password";
> +      description = ''
> +        Password for postgres admin.
> +      '';
> +    };

Currently it always generates a db-uri line from user and password, which makes it impossible to securely pass the credentials. So at the least it would need to be optional for the db-uri line to be generated.

I'd probably suggest providing only a plain db-uri option instead of user+password+host+port+database, but I'm sure there's other ways to approach this (e.g., have an extra db-uri option that overrides the generated form).

That said, I have no particularly idea of what a nixos module config *should* look like, and will defer to @SuperSandro2000's thoughts.
