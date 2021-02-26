From: "miallo" <miallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos:nixos-rebuild: allow switching to a specific generation number
Date: Fri, 26 Feb 2021 18:42:03 +0000
Message-ID: <105910.rc583842917@nixpkgs.nixlore.dev>
In-Reply-To: <105910.rc583069330@nixpkgs.nixlore.dev>
References: <105910@nixpkgs.nixlore.dev> <105910.rc583069330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105910#discussion_r583842917
X-GitHub-Login: miallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -422,11 +434,76 @@ if [ "$action" = dry-build ]; then
> [...]
> +        while read -r generation_dir; do
> +            describe_generation "$generation_dir"
> +        done |
> +        if [ -z "$json" ]; then
> +            column --separator "," --table --table-columns "Generation,Build-date,NixOS version,Kernel,Configuration Revision" |
> +                ${PAGER:less}
> +        else
> +            tr '\n' ',' | sed 's/,$//' | cat <(echo '{') - <(echo '}')

No, the output of `find` is [`sort`ed](https://github.com/NixOS/nixpkgs/blob/ea6cac67219731b5afddcfc86f9a72b86526db22/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh#L489). In a previous implementation I used globbing without special sorting, but this didn't play nicely if you had profiles like `test` and `test-1` - you probably still remembered this solution...
