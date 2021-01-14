From: "kevingriffin" <kevingriffin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: native environment
Date: Thu, 14 Jan 2021 12:27:53 +0000
Message-ID: <108947.rc557359289@nixpkgs.nixlore.dev>
In-Reply-To: <108947.rc556857075@nixpkgs.nixlore.dev>
References: <108947@nixpkgs.nixlore.dev> <108947.rc556857075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108947#discussion_r557359289
X-GitHub-Login: kevingriffin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
> @@ -105,72 +135,152 @@ in
> [...]
> +        etc."fish/interactiveShellInit.fish".source = babelfishTranslate envInteractiveShellInit;
> +     })
> +
> +      (mkIf (!cfg.useBabelfish)
> +      {
> +        etc."fish/shellInit".text = cfge.shellInit;
> +        etc."fish/loginShellInit".text = cfge.loginShellInit;
> +        etc."fish/interactiveShellInit".text = cfge.interactiveShellInit;

What's the general philosophy with allowing nix to set up `/etc`? Is it considered to be part of the activated system and just linked into `/etc` for compatibility? If so, I sort of want to say that digging into the paths in there is sort of like depending on the internal structure of, say `/run/current-system`. Is that something users expect to be able to do?

I do see the appeal of putting the non-fish files in a directory if the parent is going to be `/etc/fish`. Of course the babelfish-translated files won't go in there, as you suggested.

I don't see why using `.source` with the derivations created up top wouldn't work. That is a bit more consistent, as the configuration in then only consumed once. I'll make that change.
