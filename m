From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcfly: 0.5.8 -> 0.5.9
Date: Mon, 30 Aug 2021 03:09:14 +0000
Message-ID: <136133.rc698133334@nixpkgs.nixlore.dev>
In-Reply-To: <136133.rc698105395@nixpkgs.nixlore.dev>
References: <136133@nixpkgs.nixlore.dev> <136133.rc698105395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136133#discussion_r698133334
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mcfly/default.nix b/pkgs/tools/misc/mcfly/default.nix
> @@ -2,30 +2,21 @@
> [...]
> +    sha256 = "0i3qjgq1b8h3bzc7rxa60kq1yc2im9m6dgzrvial086a1zk8s81r";
>    };
>  
> -  postInstall = ''
> -    substituteInPlace mcfly.bash --replace '$(which mcfly)' $out/bin/mcfly
> -    substituteInPlace mcfly.zsh  --replace '$(which mcfly)' $out/bin/mcfly
> -    substituteInPlace mcfly.fish --replace '(which mcfly)' $out/bin/mcfly
> -    install -Dm644 -t $out/share/mcfly mcfly.bash

these are no longer needed, mcfly switched to the `init` subcommand since mcfly 0.5.4 (released on Feb 28, 2021)
https://github.com/cantino/mcfly#installing-using-our-install-script
