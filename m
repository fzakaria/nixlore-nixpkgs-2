From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/rust-motd: allow ordering sections
Date: Thu, 21 Sep 2023 11:12:46 +0000
Message-ID: <256407.rc1332890874@nixpkgs.nixlore.dev>
In-Reply-To: <256407.rc1332815852@nixpkgs.nixlore.dev>
References: <256407@nixpkgs.nixlore.dev> <256407.rc1332815852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256407#discussion_r1332890874
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/rust-motd.nix b/nixos/modules/programs/rust-motd.nix
> @@ -28,9 +55,35 @@ in {
> [...]
> -      };
> +        options.priority = mkOption {
> +          type = types.int;
> +          default = modules.defaultOrderPriority;
> +          description = mdDoc ''
> +            In `rust-motd`, the order of the sections in TOML correlates to the order
> +            of the items displayed in the resulting `motd`. Since attributes in Nix are
> +            ordered alphabetically, e.g. `banner` would always be before `uptime`.

Very good point. I guess I was getting tired when I wrote the explanations here, will fix that :)
