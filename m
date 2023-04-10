From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] texlive: generate bin containers from tlpdb
Date: Mon, 10 Apr 2023 19:04:07 +0000
Message-ID: <225503.rc1161995501@nixpkgs.nixlore.dev>
In-Reply-To: <225503.patch.9822bbfc3395@nixpkgs.nixlore.dev>
References: <225503@nixpkgs.nixlore.dev> <225503.patch.9822bbfc3395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225503#discussion_r1161995501
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
> @@ -144,6 +304,59 @@ let
> [...]
> +            fi
> +          done
> +
> +          if [[ -n "$run" ]] ; then
> +            for script in "$run/scripts/$scriptsFolder/$binname"{,.sh,.lua,.pl,.py,.rb,.sno,.tcl,.texlua,.tlu}; do
> +              if [[ -e "$script" ]] ; then
> +                sed -e '1s|^eval '"'"'(exit \$?0)'"'"' && eval '"'"'exec perl -S .*$|#!${perl}/bin/perl|' \
> +                    -e 's|exec java |exec ${jdk11}/bin/java |g' \

is there a particular reason for using for using `jdk11` and not `jdk` (or the latest lts version, 17)?
