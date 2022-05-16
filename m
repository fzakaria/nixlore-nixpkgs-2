From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos:nixos-rebuild: allow switching to a specific generation number
Date: Mon, 16 May 2022 05:40:06 +0000
Message-ID: <105910.rc873338592@nixpkgs.nixlore.dev>
In-Reply-To: <105910.rc873193176@nixpkgs.nixlore.dev>
References: <105910@nixpkgs.nixlore.dev> <105910.rc873193176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105910#discussion_r873338592
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -503,11 +516,85 @@ if [ "$action" = dry-build ]; then
> [...]
> +        if [ -z $json ]; then
> +            echo "$generation_number,$build_date,$nixos_version,$kernel_version,$configurationRevision$current_generation_tag"
> +        else
> +            # Escape userdefined strings
> +            nixos_version="$(jq -aR <<< "$nixos_version")"
> +            kernel_version="$(jq -aR <<< "$kernel_version")"
> +            configurationRevision="$(jq -aR <<< "$configurationRevision")"
> +            echo "{ \"generation\": $generation_number, \"date\": $build_date, \"nixosVersion\": $nixos_version, \"kernelVersion\": $kernel_version, \"configurationRevision\": $configurationRevision, \"current\": $current_generation_tag}"

Maybe add a second `echo`.
