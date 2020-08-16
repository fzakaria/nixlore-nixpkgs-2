From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/openldap: switch to slapd.d configuration with structured settings
Date: Sun, 16 Aug 2020 23:26:47 +0000
Message-ID: <94610.rc471172606@nixpkgs.nixlore.dev>
In-Reply-To: <94610.patch.db5bb4e26bb1@nixpkgs.nixlore.dev>
References: <94610@nixpkgs.nixlore.dev> <94610.patch.db5bb4e26bb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94610#discussion_r471172606
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/openldap.nix b/nixos/modules/services/databases/openldap.nix
> @@ -77,58 +135,101 @@ in
> [...]
> +              };
> +              "olcDatabase={0}config" = {
> +                attrs = {
> +                  objectClass = "olcDatabaseConfig";
> +                  olcDatabase = "{0}config";
> +                  olcAccess = [ "{0}to * by * none break" ];
> +                };
> +              };

Maybe some schema example would be nice here: https://github.com/Mic92/dotfiles/commit/666cc1d959c349defa6dab47e3077098e3ab32c2#diff-950b68ce0c8827469e259e1d33cd7d96R207
