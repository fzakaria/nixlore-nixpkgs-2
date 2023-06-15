From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.pyinvoke: install shell completions
Date: Thu, 15 Jun 2023 17:32:13 +0000
Message-ID: <237946.rc1231345060@nixpkgs.nixlore.dev>
In-Reply-To: <237946.patch.2dce714dff4c@nixpkgs.nixlore.dev>
References: <237946@nixpkgs.nixlore.dev> <237946.patch.2dce714dff4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237946#discussion_r1231345060
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/invoke/default.nix b/pkgs/development/python-modules/invoke/default.nix
> @@ -26,6 +25,13 @@ buildPythonPackage rec {
> [...]
>    ];
>  
> +  postInstall = ''
> +    mkdir -p $out/share/{bash-completion/completions,fish/vendor_completions.d,zsh/site-functions}
> +    $out/bin/inv --print-completion-script=zsh >$out/share/zsh/site-functions/_inv
> +    $out/bin/inv --print-completion-script=bash >$out/share/bash-completion/completions/inv.bash
> +    $out/bin/inv --print-completion-script=fish >$out/share/fish/vendor_completions.d/inv.fish
> +  '';

needs to be behind a canExecute conditional
