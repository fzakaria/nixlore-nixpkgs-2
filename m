From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Launch GameScope/Steam session from Display Manager
Date: Tue, 25 Apr 2023 23:18:25 +0000
Message-ID: <187507.rc1177152235@nixpkgs.nixlore.dev>
In-Reply-To: <187507.rc1174662303@nixpkgs.nixlore.dev>
References: <187507@nixpkgs.nixlore.dev> <187507.rc1174662303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187507#discussion_r1177152235
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -45,27 +82,65 @@ in {
> [...]
> +      # this fixes the "glXChooseVisual failed" bug, context: https://github.com/NixOS/nixpkgs/issues/47932
>        enable = true;
>        driSupport = true;
>        driSupport32Bit = true;
>      };
>  
> +    security.wrappers = mkIf (cfg.gamescopeSession.enable && gamescopeCfg.capSysNice) {
> +      # needed or steam fails

left a more discriptive comment
