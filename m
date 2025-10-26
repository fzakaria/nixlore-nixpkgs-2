From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh plugins: use omz-compatible paths
Date: Sun, 26 Oct 2025 11:20:57 +0000
Message-ID: <101007.rc2463742377@nixpkgs.nixlore.dev>
In-Reply-To: <101007.patch.10f01ded353d@nixpkgs.nixlore.dev>
References: <101007@nixpkgs.nixlore.dev> <101007.patch.10f01ded353d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101007#discussion_r2463742377
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zs/zsh-bd/package.nix b/pkgs/by-name/zs/zsh-bd/package.nix
> @@ -19,10 +19,16 @@ stdenv.mkDerivation {
> [...]
> -    cd $out/share/zsh-bd
> -    ln -s bd{,.plugin}.zsh
> +    runHook preInstall
> +
> +    install -D bd.zsh \
> +      $out/share/plugins/zsh-bd/bd.zsh
> +    ln -s $out/share/plugins/zsh-bd/bd.zsh \
> +      $out/share/plugins/zsh-bd/bd.plugin.zsh

Build failure was due to a typo, fixed.
