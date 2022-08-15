From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Attempt to source .profile if .xprofile not found
Date: Mon, 15 Aug 2022 19:38:27 +0000
Message-ID: <185987.rc946065163@nixpkgs.nixlore.dev>
In-Reply-To: <185987.patch.881512e23f51@nixpkgs.nixlore.dev>
References: <185987@nixpkgs.nixlore.dev> <185987.patch.881512e23f51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185987#discussion_r946065163
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
> @@ -38,8 +38,11 @@ let
>        cd "$HOME"
>  
>        # Allow the user to execute commands at the beginning of the X session.
> +      # Prefer .xprofile over .profile as most people probably won't know about .xprofile
>        if test -f ~/.xprofile; then
>            source ~/.xprofile
> +      elif test -f ~/.profile; then
> +          source ~/.profile

Sorry for being nitpicky still, but before merging this I'm not sure if it makes sense to prioritize `.xprofile` over `.profile`. 

They are unrelated and I think we'd still want to load `.profile` even if `.xprofile` exists. I can see why we might want to do this to avoid breakage, but `.xprofile` shouldn't be sourcing `.profile` anyway. Also, anyone who's setup their machine to source `~/.profile` some other way, may also encounter breakage once this is merged (because `~/.profile` will then be sourced twice).

Since `/etc/profile` & `.profile` are bash specific, I think it would make sense to group them together. We might want to eventually replace sourcing `/etc/profile` & `~/.profile` with a general way to load the login shell environment (for whatever shell is set for the user).

Kind of like what SDDM does: https://github.com/sddm/sddm/blob/develop/data/scripts/Xsession
