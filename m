From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starship: init module
Date: Fri, 06 Aug 2021 14:44:31 +0000
Message-ID: <132841.rc684291450@nixpkgs.nixlore.dev>
In-Reply-To: <132841.rc684149351@nixpkgs.nixlore.dev>
References: <132841@nixpkgs.nixlore.dev> <132841.rc684149351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132841#discussion_r684291450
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

> Also can we have it configurable for midnight commander? `starship` is not very useful there and can slow down mc. It can be checked via `MC_SID` variable like this: https://github.com/kurnevsky/dotfiles/blob/92ddfbbe53ee8cfcef5de7d9f2e58cf4db930c93/.zshrc#L161

Hmm sure, but this does make me think that somehow we are engaging in a bit of an anti-pattern by having logic for specific programs in here. Perhaps a better approach would be to just always use a variable like starship-inside-emacs, and allow users to manually control things with further config that way?
