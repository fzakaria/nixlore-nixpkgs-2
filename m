From: "samuelgrf" <samuelgrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oh-my-zsh: undefine functions that don't work on Nix
Date: Sat, 11 Jul 2020 20:45:46 +0000
Message-ID: <92950.rc453233296@nixpkgs.nixlore.dev>
In-Reply-To: <92950.rc453221518@nixpkgs.nixlore.dev>
References: <92950@nixpkgs.nixlore.dev> <92950.rc453221518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92950#discussion_r453233296
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/oh-my-zsh/default.nix b/pkgs/shells/zsh/oh-my-zsh/default.nix
> @@ -35,6 +35,13 @@ stdenv.mkDerivation rec {
>           -e 's/\# \(DISABLE_AUTO_UPDATE="true"\)/\1/' \
>     $template
>  
> +  chmod -R +w lib
> +
> +  # Remove functions that don't work on Nix
> +  sed -i -e "/uninstall_oh_my_zsh()/,/}/ d" \

It might be better to add
```
  unfunction uninstall_oh_my_zsh
  unfunction upgrade_oh_my_zsh
```
to $template, that way we wouldn't need to update a patch file after changes to the function are made and it is a simpler addition than adding a patch file.
