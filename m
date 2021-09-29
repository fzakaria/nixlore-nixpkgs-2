From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pspg: install bash completions
Date: Wed, 29 Sep 2021 19:19:09 +0000
Message-ID: <139933.rc718814633@nixpkgs.nixlore.dev>
In-Reply-To: <139933.patch.a6cbe8893c2f@nixpkgs.nixlore.dev>
References: <139933@nixpkgs.nixlore.dev> <139933.patch.a6cbe8893c2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139933#discussion_r718814633
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pspg/default.nix b/pkgs/tools/misc/pspg/default.nix
> @@ -11,11 +11,15 @@ stdenv.mkDerivation rec {
> [...]
> -  nativeBuildInputs = [ pkg-config ];
> +  nativeBuildInputs = [ pkg-config installShellFiles ];
>    buildInputs = [ gnugrep ncurses readline postgresql ];
>  
>    makeFlags = [ "PREFIX=${placeholder "out"}" ];
>  
> +  postInstall = ''
> +    installShellCompletion --bash --name pspg.bash bash-completion.sh

``installShellCompletion --bash --cmd pspg bash-completion.sh``
