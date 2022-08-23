From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.sphinxHook: Add support for multiple builders
Date: Tue, 23 Aug 2022 17:07:26 +0000
Message-ID: <188032.rc952902966@nixpkgs.nixlore.dev>
In-Reply-To: <188032.patch.19f4e14dcff3@nixpkgs.nixlore.dev>
References: <188032@nixpkgs.nixlore.dev> <188032.patch.19f4e14dcff3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188032#discussion_r952902966
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/sphinx-hook.sh b/pkgs/development/interpreters/python/hooks/sphinx-hook.sh
> @@ -35,20 +29,41 @@ buildSphinxPhase() {
> [...]
>      local docdir=""
>      runHook preInstallSphinx
>  
> -    docdir="${doc:-$out}/share/doc/${sphinxOutdir:-$name}"
> -    mkdir -p "$docdir"
> +    for __builder in "${__sphinxBuilders[@]}"; do
> +        # shellcheck disable=2154
> +        docdir="${doc:-$out}/share/doc/${pname}"

maybe let's add a comment to say that pname being defined is an assumption or maybe that's too obvious?
