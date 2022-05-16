From: "miallo" <miallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos:nixos-rebuild: allow switching to a specific generation number
Date: Mon, 16 May 2022 07:52:47 +0000
Message-ID: <105910.rc873425847@nixpkgs.nixlore.dev>
In-Reply-To: <105910.rc873192781@nixpkgs.nixlore.dev>
References: <105910@nixpkgs.nixlore.dev> <105910.rc873192781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105910#discussion_r873425847
X-GitHub-Login: miallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -503,11 +516,85 @@ if [ "$action" = dry-build ]; then
> [...]
> +        generation_base="$(basename "$generation_dir")" # Has the format "system-123-link" for generation 123
> +        no_link_gen="${generation_base%-link}"  # remove the "-link"
> +        echo "${no_link_gen##*-}" # remove everything before the last dash
> +    }
> +    describe_generation(){
> +        generation_dir="$1"
> +        generation_number="$(generation_from_dir "$generation_dir")"
> +        nixos_version="$(cat "$generation_dir/nixos-version" 2> /dev/null || echo "Unknown")"

Good point! I didn't think of that!
Though I have troubles ignoring the error with the redirect (I tried `a="$(<does_not_exist.txt 2> /dev/null)"` and it still prints "No such file or directory"). Is that even something to consider with the `nixos-version` file? I might have been a bit too defensive in the first place, but I don't know...
