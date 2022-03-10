From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zoxide-vim: init at 2021-12-10; telescope-zoxide: init at 2021-10-21
Date: Thu, 10 Mar 2022 12:39:11 +0000
Message-ID: <163534.rc823675077@nixpkgs.nixlore.dev>
In-Reply-To: <163534.patch.3ae12468e748@nixpkgs.nixlore.dev>
References: <163534@nixpkgs.nixlore.dev> <163534.patch.3ae12468e748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163534#discussion_r823675077
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -693,6 +694,18 @@ self: super: {
> [...]
> +    dependencies = with self; [ telescope-nvim ];
> +
> +    buildInputs = [ zoxide ];
> +
> +    patchPhase = ''
> +      substituteInPlace lua/telescope/_extensions/zoxide/config.lua \
> +                      --replace "zoxide query -ls" \
> +                                "${zoxide}/bin/zoxide query -ls"

```suggestion
    postPatch = ''
      substituteInPlace lua/telescope/_extensions/zoxide/config.lua \
        --replace "zoxide query -ls" "${zoxide}/bin/zoxide query -ls"
```
