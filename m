From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerdns-admin: fix build
Date: Tue, 24 May 2022 22:00:33 +0000
Message-ID: <174329.rc880984614@nixpkgs.nixlore.dev>
In-Reply-To: <174329.patch.efec13e55019@nixpkgs.nixlore.dev>
References: <174329@nixpkgs.nixlore.dev> <174329.patch.efec13e55019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174329#discussion_r880984614
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/powerdns-admin/default.nix b/pkgs/applications/networking/powerdns-admin/default.nix
> @@ -15,8 +15,27 @@ let
> [...]
> +      jsonschema = super.jsonschema.overridePythonAttrs (oldAttrs: rec {
> +        version = "3.2.0";
> +    
> +        src = python3.pkgs.fetchPypi {
> +          inherit (oldAttrs) pname;
> +          inherit version;
> +          hash = "sha256-yKhbKNN3zHc35G4tnytPRO48Dh3qxr9G3e/HGH0weXo=";
> +        };

```suggestion
        src = oldAttrs.src.override {
          inherit version;
          hash = "sha256-yKhbKNN3zHc35G4tnytPRO48Dh3qxr9G3e/HGH0weXo=";
        };
```

Only possible with `fetchPypi` to my knowledge.
