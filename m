From: "aaqaishtyaq" <aaqaishtyaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iay: add module; iay: add myself as a maintainer
Date: Tue, 27 Dec 2022 07:05:28 +0000
Message-ID: <207797.rc1057481833@nixpkgs.nixlore.dev>
In-Reply-To: <207797.rc1057300388@nixpkgs.nixlore.dev>
References: <207797@nixpkgs.nixlore.dev> <207797.rc1057300388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207797#discussion_r1057481833
X-GitHub-Login: aaqaishtyaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/iay.nix b/nixos/modules/programs/iay.nix
> @@ -0,0 +1,37 @@
> [...]
> +      description = lib.mdDoc "Whether to use minimal one-liner prompt.";
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    programs.bash.promptInit = ''
> +      if [[ $TERM != "dumb" && (-z $INSIDE_EMACS || $INSIDE_EMACS == "vterm") ]]; then
> +        PS1='$(iay ${optionalString cfg.minimalPrompt "-m"})'

Sorry. My bad!
