From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agdsn-zsh-config: init at 0.6.0
Date: Wed, 01 Feb 2023 21:19:05 +0000
Message-ID: <213206.rc1093738572@nixpkgs.nixlore.dev>
In-Reply-To: <213206.rc1092695913@nixpkgs.nixlore.dev>
References: <213206@nixpkgs.nixlore.dev> <213206.rc1092695913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213206#discussion_r1093738572
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/agdsn-zsh-config/default.nix b/pkgs/shells/zsh/agdsn-zsh-config/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    sha256 = "sha256-/l2fE4ZsZ6f89fYG9sTEV1mrXZ3MLXx6K3CTUQHiAsc=";
> +  };
> +
> +  dontBuild = true;
> +
> +  strictDeps = true;
> +  buildInputs = [ zsh coreutils procps ]
> +    ++ optional stdenv.isLinux inetutils;

I carried those over from `grml-zsh-config`. For my personal use case (which is calling this package's zshrc from `programs.zsh.interactiveShellInit`) everything works fine without these buildInputs. However, I assume there was a reason at some point for including them, and I didn't wanna risk breaking someone else's usecase who might be switching over from grml.
