From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Telescope fzy native
Date: Sat, 09 Jan 2021 08:32:49 +0000
Message-ID: <106592.rc554310241@nixpkgs.nixlore.dev>
In-Reply-To: <106592.patch.977be54aecd4@nixpkgs.nixlore.dev>
References: <106592@nixpkgs.nixlore.dev> <106592.patch.977be54aecd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106592#discussion_r554310241
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -579,6 +579,20 @@ self: super: {
>      dependencies = with super; [ bclose-vim ];
>    });
>  
> +  telescope-fzy-native-nvim = super.telescope-fzy-native-nvim.overrideAttrs(old: {
> +    # it already contains precompiled libraries
> +    # rm them and build our own
> +    preFixup = ''

`make` should be invoked in the the build phase, it looks a bit strange to call it in the fixup phase: https://nixos.org/manual/nixpkgs/stable/#ssec-fixup-phase
