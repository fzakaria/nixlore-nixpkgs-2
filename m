From: "timstott" <timstott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxPlugins.tmux-fzf: init at unstable-2020-11-12
Date: Fri, 20 Nov 2020 08:01:26 +0000
Message-ID: <95275.rc527502712@nixpkgs.nixlore.dev>
In-Reply-To: <95275.patch.b6340e5030cd@nixpkgs.nixlore.dev>
References: <95275@nixpkgs.nixlore.dev> <95275.patch.b6340e5030cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95275#discussion_r527502712
X-GitHub-Login: timstott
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

I would recommend you take a look at existing substitute functions `nixpkgs` offers https://nixos.org/manual/nixpkgs/stable/#ssec-stdenv-functions. Perhaps `substituteInPlace` could be a good fit here.
