From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starship: init module
Date: Fri, 06 Aug 2021 15:23:50 +0000
Message-ID: <132841.rc684319939@nixpkgs.nixlore.dev>
In-Reply-To: <132841.rc684149351@nixpkgs.nixlore.dev>
References: <132841@nixpkgs.nixlore.dev> <132841.rc684149351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132841#discussion_r684319939
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/starship.nix b/nixos/modules/programs/starship.nix
> @@ -0,0 +1,62 @@
> [...]
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    environment.systemPackages = [ cfg.package ];
> +
> +    programs.bash.promptInit = mkIf cfg.enableBashIntegration ''
> +      if [[ $TERM != "dumb" && (-z $INSIDE_EMACS || $INSIDE_EMACS == "vterm" || ''${STARSHIP_INSIDE_EMACS-no} != "no") ]]; then

>  to make sure that users are able to insert their code before this init is executed. 

Probably just create a custom `initBefore` variable for starship.
