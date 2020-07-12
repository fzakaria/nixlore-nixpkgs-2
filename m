From: "scolobb" <scolobb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oh-my-zsh: undefine functions that don't work on Nix
Date: Sun, 12 Jul 2020 16:48:22 +0000
Message-ID: <92950.rc453338685@nixpkgs.nixlore.dev>
In-Reply-To: <92950.rc453221518@nixpkgs.nixlore.dev>
References: <92950@nixpkgs.nixlore.dev> <92950.rc453221518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92950#discussion_r453338685
X-GitHub-Login: scolobb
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

This is probably the best way to go about it, since patching the sources is inherently fragile.  You should be able to add those two lines just after `cat >> $template <<- EOF`.

I didn't know `unfunction` even existed, that's a cool name :slightly_smiling_face:
