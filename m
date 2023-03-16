From: "vincentbernat" <vincentbernat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dunst: install Zsh completion files
Date: Thu, 16 Mar 2023 06:18:07 +0000
Message-ID: <221272.rc1138174732@nixpkgs.nixlore.dev>
In-Reply-To: <221272.rc1136690437@nixpkgs.nixlore.dev>
References: <221272@nixpkgs.nixlore.dev> <221272.rc1136690437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221272#discussion_r1138174732
X-GitHub-Login: vincentbernat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dunst/default.nix b/pkgs/applications/misc/dunst/default.nix
> @@ -38,6 +38,10 @@ stdenv.mkDerivation rec {
>    postInstall = ''
>      wrapProgram $out/bin/dunst \
>        --set GDK_PIXBUF_MODULE_FILE "$GDK_PIXBUF_MODULE_FILE"
> +
> +    install -D contrib/_dunst.zshcomp $out/share/zsh/site-functions/_dunst
> +    install -D contrib/_dunstctl.zshcomp $out/share/zsh/site-functions/_dunstctl
> +    sed -i "s@jq -M@${jq}/bin/jq -M@" $out/share/zsh/site-functions/_dunstctl

Done.
