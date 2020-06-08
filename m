From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitit: init at 0.13.0.0
Date: Mon, 08 Jun 2020 22:44:15 +0000
Message-ID: <89795.rc437041602@nixpkgs.nixlore.dev>
In-Reply-To: <89795.rc436635142@nixpkgs.nixlore.dev>
References: <89795@nixpkgs.nixlore.dev> <89795.rc436635142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89795#discussion_r437041602
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1405,6 +1405,9 @@ self: super: {
>    # $HOME, which we don't have in our build sandbox.
>    cabal-install-parsers = dontCheck super.cabal-install-parsers;
>  
> +  # gitit is unbroken in the latest release
> +  gitit = markUnbroken super.gitit;

@Profpatsch Unfortunately, not as far as I know.

I wrote about it a little in this post:

https://discourse.nixos.org/t/haskellpackages-stm-containers-fails-to-build/5416/4

Also, @maralorn recently created a blog post that included a short section explaining how this works:

https://mpickering.github.io/ide/posts/2020-06-05-ghcide-and-nixpkgs.html

----------------

Oh, and I should add that if all you do is use `markUnbroken`, because of how the Haskell stuff works, Hydra won't build the derivation for you.
