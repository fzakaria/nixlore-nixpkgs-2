From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] didyoumean: 1.1.0 -> 1.1.3
Date: Mon, 15 Aug 2022 20:02:37 +0000
Message-ID: <186557.rc946081553@nixpkgs.nixlore.dev>
In-Reply-To: <186557.patch.a55ca588f524@nixpkgs.nixlore.dev>
References: <186557@nixpkgs.nixlore.dev> <186557.patch.a55ca588f524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186557#discussion_r946081553
X-GitHub-Login: Mindavi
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

Are _all_ tests broken? Always nice to have some working tests.
