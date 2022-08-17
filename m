From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Attempt to source .profile if .xprofile not found
Date: Wed, 17 Aug 2022 17:05:41 +0000
Message-ID: <185987.rc948213340@nixpkgs.nixlore.dev>
In-Reply-To: <185987.rc946065163@nixpkgs.nixlore.dev>
References: <185987@nixpkgs.nixlore.dev> <185987.rc946065163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185987#discussion_r948213340
X-GitHub-Login: ghost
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

Yeah, I would've liked that we use that `Xsession` directly, but it doesn't state why the wrapper was introduced in the wrapper itself. Your nitpick is reasonable. I'll make the change and test it :slightly_smiling_face:
