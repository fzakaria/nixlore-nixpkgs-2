From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustdesk: init at 1.1.8
Date: Fri, 18 Feb 2022 22:43:32 +0000
Message-ID: <160782.rc810383940@nixpkgs.nixlore.dev>
In-Reply-To: <160782.patch.681fdf81b6e6@nixpkgs.nixlore.dev>
References: <160782@nixpkgs.nixlore.dev> <160782.patch.681fdf81b6e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160782#discussion_r810383940
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/rustdesk/default.nix b/pkgs/applications/networking/remote/rustdesk/default.nix
> @@ -0,0 +1,122 @@
> [...]
> +    cd $out/share
> +    exec $out/bin/rustdesk-unwrapped "\$@"
> +    EOF
> +
> +    install -Dm0644 $src/logo.svg $out/share/icons/hicolor/scalable/apps/rustdesk.svg
> +
> +    install -Dm0644 /dev/stdin "$out/share/applications/rustdesk.desktop"  << EOF
> +    [Desktop Entry]

This could be using `makeDesktopItem`, I think
