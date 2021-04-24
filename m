From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] common-updater-scripts: Support flake-compat repos
Date: Sat, 24 Apr 2021 14:16:09 +0000
Message-ID: <120488.rc619664837@nixpkgs.nixlore.dev>
In-Reply-To: <120488.rc619648947@nixpkgs.nixlore.dev>
References: <120488@nixpkgs.nixlore.dev> <120488.rc619648947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120488#discussion_r619664837
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/common-updater/scripts/update-source-version b/pkgs/common-updater/scripts/update-source-version
> @@ -75,11 +79,39 @@ if [[ -z "$versionKey" ]]; then
>      versionKey=version
>  fi
>  
> +# Allow finding packages among flake outputs in repos using flake-compat.
> +pname=$(nix-instantiate $systemArg --eval --strict -A "$attr.name" || echo)
> +if [[ -z "$pname" ]]; then

I am aware but I prefer to use quotes everywhere to normalize their use/maintain the habit of using them.
