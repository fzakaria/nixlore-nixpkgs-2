From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.vim-clang-format: init at 2019-05-15
Date: Fri, 14 Aug 2020 13:22:11 +0000
Message-ID: <95366.rc470619867@nixpkgs.nixlore.dev>
In-Reply-To: <95366.rc470232708@nixpkgs.nixlore.dev>
References: <95366@nixpkgs.nixlore.dev> <95366.rc470232708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95366#discussion_r470619867
X-GitHub-Login: siriobalmelli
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

ok, tracking.

My experience falls a bit short here, and I didn't see any other examples in `overrides.nix` of how one would patch in a dependency like that 😅 

For simplicity's sake I've opted for *just* the standard plugin for now, and I'm betting a large majority of users for this plugin will already have `clang-format` in their environment.

If you're not happy with this approach I'm happy to figure out patching, please point to any docs/examples and I'll got work through it 😄
