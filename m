From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agdsn-zsh-config: init at 0.6.0
Date: Fri, 03 Feb 2023 00:55:22 +0000
Message-ID: <213206.rc1095241330@nixpkgs.nixlore.dev>
In-Reply-To: <213206.rc1095207720@nixpkgs.nixlore.dev>
References: <213206@nixpkgs.nixlore.dev> <213206.rc1095207720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213206#discussion_r1095241330
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/agdsn-zsh-config/default.nix b/pkgs/shells/zsh/agdsn-zsh-config/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  };
> +
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    install -D -m644 zshrc-base-hw.zsh $out/etc/zsh/zshrc
> +    install -D -m644 zshrc-home.zsh $out/etc/skel/.zshrc
> +    install -D -m644 zshrc-home.zsh $out/etc/zsh/newuser.zshrc.recommended

I spoke with the upstream maintainer personally, he told me that the `-agdsn` suffix is a hack because on Debian these files would conflict with the ones zsh ships itself, and that I should use the default paths if possible.
