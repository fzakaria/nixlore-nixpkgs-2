From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunarvim: init 1.3.0
Date: Sun, 24 Sep 2023 19:49:08 +0000
Message-ID: <257063.rc1335236524@nixpkgs.nixlore.dev>
In-Reply-To: <257063.patch.266e0f99a483@nixpkgs.nixlore.dev>
References: <257063@nixpkgs.nixlore.dev> <257063.patch.266e0f99a483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257063#discussion_r1335236524
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lunarvim/package.nix b/pkgs/by-name/lu/lunarvim/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "An IDE layer for Neovim with sane defaults";
> +    homepage = "https://www.lunarvim.org/";
> +    license = licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ loveisgrief ];
> +    platforms = platforms.all;

[Neovim has `platforms.unix` set](https://github.com/NixOS/nixpkgs/blob/715d72e967ec1dd5ecc71290ee072bcaf5181ed6/pkgs/applications/editors/neovim/default.nix#L161). I guess technically Neovim and LunarVim have Windows packages, but this isn't the case for the Nix derivations.

```suggestion
    platforms = platforms.unix;
```
