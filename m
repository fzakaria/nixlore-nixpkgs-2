From: "KyleOndy" <KyleOndy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-vi-mode: init at 0.8.5
Date: Fri, 19 Nov 2021 15:40:30 +0000
Message-ID: <146272.rc753305835@nixpkgs.nixlore.dev>
In-Reply-To: <146272.rc753298788@nixpkgs.nixlore.dev>
References: <146272@nixpkgs.nixlore.dev> <146272.rc753298788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146272#discussion_r753305835
X-GitHub-Login: KyleOndy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zsh-vi-mode/default.nix b/pkgs/shells/zsh/zsh-vi-mode/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    sha256 = "EOYqHh0rcgoi26eopm6FTl81ehak5kXMmzNcnJDH8/E=";
> +  };
> +
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    mkdir -p $out
> +    cp *.zsh $out/

I have seen that, and thought about it before submitting this MR. Being unfamiliar with ZSHs packaging and module system I was duplicating what the [install section says for `zsh-vi-mode`](https://github.com/jeffreytse/zsh-vi-mode#%EF%B8%8F-installation)

```bash
git clone https://github.com/jeffreytse/zsh-vi-mode.git $HOME/.zsh-vi-mode
source $HOME/.zsh-vi-mode/zsh-vi-mode.plugin.zsh
```
Thinking about it, there is no reason I shouldn't be able to package it under `$out/share/zsh-vi-mode` and follow he existing nix conventions.
