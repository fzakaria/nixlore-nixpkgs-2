From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starship: init module
Date: Fri, 06 Aug 2021 14:42:32 +0000
Message-ID: <132841.rc684290057@nixpkgs.nixlore.dev>
In-Reply-To: <132841.rc684149351@nixpkgs.nixlore.dev>
References: <132841@nixpkgs.nixlore.dev> <132841.rc684149351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132841#discussion_r684290057
X-GitHub-Login: colonelpanic8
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

> How is this `STARSHIP_INSIDE_EMACS` variable defined? Or what is it used for? `home-manager` doesn't have it.

It's not defined by default, however you are free to add something I itializing it, which would then allow the use of starship inside of emacs. This must be done before this initialization but it is certainly possible.

I considered using a nix option to control this, but I actually want to be able to dynamically control this, and this approach also let's different users do different things.
