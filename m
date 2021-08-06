From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starship: init module
Date: Fri, 06 Aug 2021 15:21:13 +0000
Message-ID: <132841.rc684318138@nixpkgs.nixlore.dev>
In-Reply-To: <132841.rc684149351@nixpkgs.nixlore.dev>
References: <132841@nixpkgs.nixlore.dev> <132841.rc684149351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132841#discussion_r684318138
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

> Perhaps a better approach would be to just always use a variable like starship-inside-emacs, and allow users to manually control things with further config that way?

Yeah, it might be better. But then we need to make/rename this variable to something more generic and have to make sure that users are able to insert their code before this init is executed. And I'd leave this emacs machinery anyway, because it's a good default. Otherwise everyone who uses emacs will have to insert his code to init.
