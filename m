From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] himalaya-vim: repo split & migrated
Date: Fri, 18 Nov 2022 15:28:23 +0000
Message-ID: <195927.rc1026572604@nixpkgs.nixlore.dev>
In-Reply-To: <195927.patch.c8869d1377f3@nixpkgs.nixlore.dev>
References: <195927@nixpkgs.nixlore.dev> <195927.patch.c8869d1377f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195927#discussion_r1026572604
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -471,20 +471,9 @@ self: super: {
>      dependencies = with self; [ lush-nvim ];
>    });
>  
> -  himalaya-vim = buildVimPluginFrom2Nix {
> -    pname = "himalaya-vim";
> -    inherit (himalaya) src version;
> +  himalaya-vim = super.himalaya-vim.overrideAttrs (old: {
>      dependencies = with self; [ himalaya ];

I tried it out and ran into this:
```
E605: Exception not caught: Himalaya CLI not found, see https://github.com/soywod/himalaya#installation
```
since I don't have `himalay` in `PATH`, this patch fixes the issue for me
```suggestion
    postPatch = ''
      substituteInPlace plugin/himalaya.vim \
        --replace "if !executable('himalaya')" "if v:false"
      substituteInPlace autoload/himalaya/request.vim \
        --replace "'himalaya" "'${himalaya}/bin/himalaya"
    '';
```
