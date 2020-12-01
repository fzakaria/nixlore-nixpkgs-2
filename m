From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacevim: init at v1.5.0
Date: Tue, 01 Dec 2020 18:33:53 +0000
Message-ID: <93365.rc533633777@nixpkgs.nixlore.dev>
In-Reply-To: <93365.patch.01f5b9aabaed@nixpkgs.nixlore.dev>
References: <93365@nixpkgs.nixlore.dev> <93365.patch.01f5b9aabaed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93365#discussion_r533633777
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/spacevim/default.nix b/pkgs/applications/editors/spacevim/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    # trailing slash very important for SPACEVIMDIR
> +    makeWrapper "${vim-customized}/bin/vim" "$out/bin/spacevim" \
> +        --add-flags "-u $out/SpaceVim/vimrc" --set SPACEVIMDIR "${spacevimdir}/" \
> +        --prefix PATH : ${lib.makeBinPath [ fzf gitAndTools.git ripgrep]}
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "SpaceVim - Modern Vim distribution";

```suggestion
    description = "Modern Vim distribution";
```
