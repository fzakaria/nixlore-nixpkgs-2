From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zoxide-vim: init at 2021-12-10; telescope-zoxide: init at 2021-10-21
Date: Thu, 10 Mar 2022 12:39:30 +0000
Message-ID: <163534.rc823675405@nixpkgs.nixlore.dev>
In-Reply-To: <163534.patch.3ae12468e748@nixpkgs.nixlore.dev>
References: <163534@nixpkgs.nixlore.dev> <163534.patch.3ae12468e748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163534#discussion_r823675405
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1076,6 +1089,16 @@ self: super: {
> [...]
>  
> +  zoxide-vim = super.zoxide-vim.overrideAttrs (old: {
> +    buildInputs = [ zoxide ];
> +
> +    patchPhase = ''
> +      substituteInPlace autoload/zoxide.vim \
> +                      --replace "'zoxide_executable', 'zoxide'" \
> +                                "'zoxide_executable', ${zoxide}/bin/zoxide"

```suggestion
    postPatch = ''
      substituteInPlace autoload/zoxide.vim \
        --replace "'zoxide_executable', 'zoxide'" "'zoxide_executable', ${zoxide}/bin/zoxide"
```
