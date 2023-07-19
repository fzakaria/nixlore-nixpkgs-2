From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nano: refactor nanorc creation
Date: Wed, 19 Jul 2023 11:14:36 +0000
Message-ID: <220481.rc1267926935@nixpkgs.nixlore.dev>
In-Reply-To: <220481.rc1267916911@nixpkgs.nixlore.dev>
References: <220481@nixpkgs.nixlore.dev> <220481.rc1267916911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220481#discussion_r1267926935
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nano.nix b/nixos/modules/programs/nano.nix
> @@ -35,8 +35,17 @@ in
> [...]
> +          ''include "${pkgs.nano}/share/nano/*.nanorc"''
> +          ""
> +      ])
> +      ++ ( lib.optionals (cfg.nanorc != "") [
> +        "# The lines below have been set from value of programs.nano.nanorc"
> +        cfg.nanorc
> +      ])
> +    );

#244324
