From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-output-monitor: Add zsh completion for nom-build
Date: Wed, 09 Mar 2022 21:45:45 +0000
Message-ID: <163441.rc823117924@nixpkgs.nixlore.dev>
In-Reply-To: <163441.rc822676354@nixpkgs.nixlore.dev>
References: <163441@nixpkgs.nixlore.dev> <163441.rc822676354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163441#discussion_r823117924
X-GitHub-Login: maralorn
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

I wondered about that as well, but currently nom-build itself does not live in that repo. And handing out completion files for an executable that we don‘t offer sounds weird.
I have thought about moving nom-build into the package, but the wrapper to put expect in the patch would be as large as the nom-build script is now.
