From: "dguenther" <dguenther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: 3.9.0 -> 3.12.0
Date: Mon, 01 Nov 2021 06:25:42 +0000
Message-ID: <143930.rc739981461@nixpkgs.nixlore.dev>
In-Reply-To: <143930.rc739883520@nixpkgs.nixlore.dev>
References: <143930@nixpkgs.nixlore.dev> <143930.rc739883520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143930#discussion_r739981461
X-GitHub-Login: dguenther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/code-server/default.nix b/pkgs/servers/code-server/default.nix
> @@ -151,40 +154,80 @@ in stdenv.mkDerivation rec {
> [...]
>  
> -    # install vscode dependencies without running script for all vscode packages
> -    # that require patching for postinstall scripts to succeed
> -    for d in lib/vscode lib/vscode/build; do
> -      yarn --offline --cwd $d --offline --ignore-scripts
> -    done
> +    # patch shebangs of everything, also cached files, as otherwise postinstall
> +    # will not be able to find /usr/bin/env, as it does not exist in sandbox

I removed the reference to `/usr/bin/env` from the comment on this, let me know if it needs additional changes.
