From: "robx" <robx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Postgrest Service
Date: Mon, 19 Sep 2022 13:31:16 +0000
Message-ID: <191201.rc974251489@nixpkgs.nixlore.dev>
In-Reply-To: <191201.rc972828483@nixpkgs.nixlore.dev>
References: <191201@nixpkgs.nixlore.dev> <191201.rc972828483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191201#discussion_r974251489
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

What I use currently is `db-uri = "@/secrets/db-uri"` in the postgrest config, which makes PostgREST read the whole db URI from file; I don't think there's support right now for reading just the password from file though.
