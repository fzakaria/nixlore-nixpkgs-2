From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lastpass-cli: Add gitcredentials helper and format
Date: Thu, 10 Jun 2021 11:50:48 +0000
Message-ID: <126472.rc649108670@nixpkgs.nixlore.dev>
In-Reply-To: <126472.patch.75a47625ad3f@nixpkgs.nixlore.dev>
References: <126472@nixpkgs.nixlore.dev> <126472.patch.75a47625ad3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126472#discussion_r649108670
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/lastpass-cli/default.nix b/pkgs/tools/security/lastpass-cli/default.nix
> @@ -15,21 +26,26 @@ stdenv.mkDerivation rec {
> [...]
>    ];
>  
>    installTargets = [ "install" "install-doc" ];
>  
>    postInstall = ''
>      install -Dm644 -T ../contrib/lpass_zsh_completion $out/share/zsh/site-functions/_lpass
>      install -Dm644 -T ../contrib/completions-lpass.fish $out/share/fish/vendor_completions.d/lpass.fish
> +    install -Dm755 -T ../contrib/examples/git-credential-lastpass $out/bin/git-credential-lastpass

Technically this is the only line I've added 🙂
