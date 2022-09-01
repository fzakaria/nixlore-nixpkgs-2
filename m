From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Launch GameScope/Steam session from Display Manager
Date: Thu, 01 Sep 2022 06:56:57 +0000
Message-ID: <187507.rc960284049@nixpkgs.nixlore.dev>
In-Reply-To: <187507.rc959012901@nixpkgs.nixlore.dev>
References: <187507@nixpkgs.nixlore.dev> <187507.rc959012901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187507#discussion_r960284049
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -39,6 +65,20 @@ in {
> [...]
> +        group = "root";
> +        source = "${pkgs.bubblewrap}/bin/bwrap";
> +        setuid = true;
> +      };
> +    };
> +
> +    programs.gamescope.enable = mkIf cfg.gamescopeSession true;
> +    programs.gamescope.args = mkIf cfg.gamescopeSession [ "-e" ];

We should probably use the long-form flag `--steam` along with a comment.
