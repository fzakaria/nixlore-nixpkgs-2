From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsWrapper: fix mishandling of empty package list
Date: Tue, 19 Apr 2022 19:16:40 +0000
Message-ID: <169316.rc853406505@nixpkgs.nixlore.dev>
In-Reply-To: <169316.rc853394563@nixpkgs.nixlore.dev>
References: <169316@nixpkgs.nixlore.dev> <169316.rc853394563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169316#discussion_r853406505
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/emacs/wrapper.nix b/pkgs/build-support/emacs/wrapper.nix
> @@ -196,12 +197,18 @@ runCommand
>      # Wrap emacs and friends so they find our site-start.el before the original.
>      for prog in $emacs/bin/*; do # */
>        local progname=$(basename "$prog")
> +      local autoloadExpression=""
>        rm -f "$out/bin/$progname"
> +      if [[ "$(basename -- $prog)" == emacs ]] ;then

The quotes in this case are not needed since none of the parts contain whitespace, but I can change it if you want.
