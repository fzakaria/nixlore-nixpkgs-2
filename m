From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.vim-clang-format: init at 2019-05-15
Date: Thu, 13 Aug 2020 20:36:30 +0000
Message-ID: <95366.rc470232708@nixpkgs.nixlore.dev>
In-Reply-To: <95366.r467111479@nixpkgs.nixlore.dev>
References: <95366@nixpkgs.nixlore.dev> <95366.r467111479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95366#discussion_r470232708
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

I would prefer patching, and avoid adding stuff to a user's path
