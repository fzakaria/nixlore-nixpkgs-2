From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add mani cli tool
Date: Tue, 16 Nov 2021 18:22:59 +0000
Message-ID: <146157.rc750547674@nixpkgs.nixlore.dev>
In-Reply-To: <146157.patch.fb2b2f8ab27f@nixpkgs.nixlore.dev>
References: <146157@nixpkgs.nixlore.dev> <146157.patch.fb2b2f8ab27f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146157#discussion_r750547674
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mani/default.nix b/pkgs/development/tools/mani/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  postInstall = ''
> +    # generate completion scripts for mani
> +    export HOME="$NIX_BUILD_TOP"
> +    mkdir -p $out/share/{bash-completion/completions,fish/vendor_completions.d,zsh/site-functions}
> +    $out/bin/mani completion bash > "$out/share/bash-completion/completions/mani"
> +    $out/bin/mani completion fish > $out/share/fish/vendor_completions.d/mani.fish
> +    $out/bin/mani completion zsh > $out/share/zsh/site-functions/_mani

Though that works, the standard  nixpkgs way uses `installShellCompletion`.
