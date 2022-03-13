From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Elixir configuration settings format
Date: Sun, 13 Mar 2022 15:36:57 +0000
Message-ID: <119049.rc825466056@nixpkgs.nixlore.dev>
In-Reply-To: <119049.rc816085911@nixpkgs.nixlore.dev>
References: <119049@nixpkgs.nixlore.dev> <119049.rc816085911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119049#discussion_r825466056
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -147,4 +156,202 @@ rec {
> [...]
> +            str
> +            (attrsOf valueType)
> +            (listOf valueType)
> +          ]) // {
> +          description = "Elixir value";
> +        };
> +      in
> +      attrsOf (attrsOf (valueType));

Yes, the first key is the name (or rather atom) of the application to configure, the second is the configuration key, and then you can have whatever configuration value you want.
