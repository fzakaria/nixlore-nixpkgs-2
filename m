From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-output-monitor: Add zsh completion for nom-build
Date: Wed, 09 Mar 2022 13:59:38 +0000
Message-ID: <163441.rc822676354@nixpkgs.nixlore.dev>
In-Reply-To: <163441.patch.5c924dc3b9a5@nixpkgs.nixlore.dev>
References: <163441@nixpkgs.nixlore.dev> <163441.patch.5c924dc3b9a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163441#discussion_r822676354
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nix-output-monitor/default.nix b/pkgs/tools/nix/nix-output-monitor/default.nix
> @@ -140,11 +141,18 @@ mkDerivation {
> [...]
>      ${expect}/bin/unbuffer nix-build "\$@" 2>&1 | exec $out/bin/nom
>      EOF
>      chmod a+x $out/bin/nom-build
> +    installShellCompletion --zsh --name _nom-build ${
> +      builtins.toFile "completion.zsh" ''
> +        #compdef nom-build
> +        compdef nom-build=nix-build
> +      ''

I wonder if that file should actually live inside the nix-output-monitor repository instead.
