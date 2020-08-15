From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.vim-clang-format: init at 2019-05-15
Date: Sat, 15 Aug 2020 00:15:52 +0000
Message-ID: <95366.rc470912350@nixpkgs.nixlore.dev>
In-Reply-To: <95366.rc470232708@nixpkgs.nixlore.dev>
References: <95366@nixpkgs.nixlore.dev> <95366.rc470232708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95366#discussion_r470912350
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -576,6 +579,10 @@ self: super: {
>      passthru.python3Dependencies = ps: with ps; [ beancount ];
>    });
>  
> +  vim-clang-format = super.vim-clang-format.overrideAttrs(old: {
> +    propagatedBuildInputs = [ clang-tools ];
> +  });

Hmm, I can't find any great examples either, but I'm fine with refining it in a different PR.

I think most people will figure out that they need `clang-format` available for it to work.

maybe propagating is the solution, and I've been reviewing too many python packages
