From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunarvim: init 1.3.0
Date: Sun, 24 Sep 2023 11:18:28 +0000
Message-ID: <257063.rc1335164094@nixpkgs.nixlore.dev>
In-Reply-To: <257063.patch.266e0f99a483@nixpkgs.nixlore.dev>
References: <257063@nixpkgs.nixlore.dev> <257063.patch.266e0f99a483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257063#discussion_r1335164094
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lunarvim/package.nix b/pkgs/by-name/lu/lunarvim/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "An IDE layer for Neovim with sane defaults";
> +    homepage = "https://www.lunarvim.org/";
> +    license = licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ loveisgrief ];

You should add the `mainProgram` attribute so that e.g. `lib.getExe` works properly.
```suggestion
    maintainers = with lib.maintainers; [ loveisgrief ];
    mainProgram = "lvim";
```
