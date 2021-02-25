From: "miallo" <miallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos:nixos-rebuild: allow switching to a specific generation number
Date: Thu, 25 Feb 2021 18:31:15 +0000
Message-ID: <105910.rc583069330@nixpkgs.nixlore.dev>
In-Reply-To: <105910.patch.487a3e98a06e@nixpkgs.nixlore.dev>
References: <105910@nixpkgs.nixlore.dev> <105910.patch.487a3e98a06e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105910#discussion_r583069330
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

Should the `--json` output be an array instead of an object? That way it might be easier to get the information for relative generations (`echo '[{"a":"1"},{"a":"2"}]' | jq last`), but as an object it is easier for absolute numbers (`echo '{"1": {"a":"3"},"2":{"a":"4"}}' | jq '."1"'`).
