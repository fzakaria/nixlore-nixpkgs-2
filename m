From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Launch GameScope/Steam session from Display Manager
Date: Tue, 30 Aug 2022 23:26:43 +0000
Message-ID: <187507.rc959012901@nixpkgs.nixlore.dev>
In-Reply-To: <187507.patch.449fde8a09f3@nixpkgs.nixlore.dev>
References: <187507@nixpkgs.nixlore.dev> <187507.patch.449fde8a09f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187507#discussion_r959012901
X-GitHub-Login: IvarWithoutBones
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

Might be useful to add a comment explaining what this flag does.
