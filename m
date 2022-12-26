From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iay: add module; iay: add myself as a maintainer
Date: Mon, 26 Dec 2022 17:59:19 +0000
Message-ID: <207797.rc1057310787@nixpkgs.nixlore.dev>
In-Reply-To: <207797.rc1057300388@nixpkgs.nixlore.dev>
References: <207797@nixpkgs.nixlore.dev> <207797.rc1057300388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207797#discussion_r1057310787
X-GitHub-Login: omasanori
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

Is `PS1="$(iay)"` correct? It won't update the info on my machine after `cd`.
