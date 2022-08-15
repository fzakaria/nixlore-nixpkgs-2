From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] didyoumean: 1.1.0 -> 1.1.3
Date: Mon, 15 Aug 2022 21:49:57 +0000
Message-ID: <186557.rc946157768@nixpkgs.nixlore.dev>
In-Reply-To: <186557.rc946081553@nixpkgs.nixlore.dev>
References: <186557@nixpkgs.nixlore.dev> <186557.rc946081553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186557#discussion_r946157768
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/didyoumean/default.nix b/pkgs/tools/misc/didyoumean/default.nix
> @@ -2,32 +2,54 @@
> [...]
> +  postInstall = ''
> +    installManPage man/dym.1
> +    installShellCompletion completions/dym.{bash,fish}
> +    installShellCompletion --zsh completions/_dym
> +  '';
> +
> +  # Clipboard doesn't exist in test environment
> +  doCheck = false;

There is only _one_ test in the project.
