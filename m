From: "KyleOndy" <KyleOndy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxPlugins.tmux-fzf: init at unstable-2020-11-12
Date: Fri, 20 Nov 2020 12:32:39 +0000
Message-ID: <95275.rc527661088@nixpkgs.nixlore.dev>
In-Reply-To: <95275.rc527502712@nixpkgs.nixlore.dev>
References: <95275@nixpkgs.nixlore.dev> <95275.rc527502712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95275#discussion_r527661088
X-GitHub-Login: KyleOndy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -387,8 +387,8 @@ in rec {
>        sha256 = "0vavbmwhpqxk26avzbnjjswsv6cd7s0sdilwppxqjdif2zm6jg9k";
>      };
>      postInstall = ''
> -      sed -i -e 's|fzf |${pkgs.fzf}/bin/fzf |g' $target/main.sh
> -      sed -i -e 's|sed |${pkgs.gnused}/bin/sed |g' $target/main.sh
> +      find $target -type f -print0 | xargs -0 sed -i -e 's|fzf |${pkgs.fzf}/bin/fzf |g'

Very cool. Thanks for that link. That seems like a much better way to go.
