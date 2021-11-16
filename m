From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim-utils: better error message if duplicates
Date: Tue, 16 Nov 2021 17:08:01 +0000
Message-ID: <146237.rc750488724@nixpkgs.nixlore.dev>
In-Reply-To: <146237.rc750475253@nixpkgs.nixlore.dev>
References: <146237@nixpkgs.nixlore.dev> <146237.rc750475253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146237#discussion_r750488724
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/vim-utils.nix b/pkgs/misc/vim-plugins/vim-utils.nix
> @@ -199,6 +199,10 @@ let
>  
>      linkVimlPlugin = plugin: packageName: dir: ''
>        mkdir -p $out/pack/${packageName}/${dir}
> +      if test -e "$out/pack/${packageName}/${dir}/${lib.getName plugin}"; then
> +        echo -e "\nERROR - Duplicated vim plugin: ${lib.getName plugin}\n"

Done, thanks @bjornfor
