From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-vi-mode: init at 0.8.5
Date: Fri, 19 Nov 2021 15:33:34 +0000
Message-ID: <146272.rc753298788@nixpkgs.nixlore.dev>
In-Reply-To: <146272.patch.e7e3480530b3@nixpkgs.nixlore.dev>
References: <146272@nixpkgs.nixlore.dev> <146272.patch.e7e3480530b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146272#discussion_r753298788
X-GitHub-Login: thiagokokada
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

Looking at other zsh plugin derivations they all seem to put their files on `$out/share/<plugin-name>` instead, while currently your derivation is putting them on `$out/<plugin-name>`.

I think we should follow this pattern.
