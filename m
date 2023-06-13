From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dconf: support generating from attrs
Date: Tue, 13 Jun 2023 10:49:37 +0000
Message-ID: <234615.rc1227927815@nixpkgs.nixlore.dev>
In-Reply-To: <234615.rc1227436606@nixpkgs.nixlore.dev>
References: <234615@nixpkgs.nixlore.dev> <234615.rc1227436606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234615#discussion_r1227927815
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/dconf.nix b/nixos/modules/programs/dconf.nix
> @@ -1,55 +1,174 @@
> [...]
> +                    options = {
> +                      keyfiles = lib.mkOption {
> +                        type = with lib.types; listOf (oneOf [ path package ]);
> +                        default = [ ];
> +                        description = lib.mdDoc "A list of dconf keyfiles.";
> +                      };
> +                      settings = lib.mkOption {
> +                        type = lib.types.attrs;

Right. I am asking why was this decision made. Is it just to make locks implementation cleaner? Or are there some benefits for users?
