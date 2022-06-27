From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] asciidoc: 9.1.0 -> 10.2.0
Date: Mon, 27 Jun 2022 18:40:11 +0000
Message-ID: <179254.rc907688686@nixpkgs.nixlore.dev>
In-Reply-To: <179254.patch.601d9db27f32@nixpkgs.nixlore.dev>
References: <179254@nixpkgs.nixlore.dev> <179254.patch.601d9db27f32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179254#discussion_r907688686
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/asciidoc/default.nix b/pkgs/tools/typesetting/asciidoc/default.nix
> @@ -260,55 +254,58 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  checkInputs = [ sourceHighlight ];
> -  doCheck = true;
> +  postBuild = ''
> +    make manpages
> +  '';
> +
> +  postInstall = ''

If we make postBuild conditional for cross-compilation, this should also be conditional.
