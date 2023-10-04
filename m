From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: run activation inside systemd-run
Date: Wed, 04 Oct 2023 10:15:56 +0000
Message-ID: <258571.rc1345554397@nixpkgs.nixlore.dev>
In-Reply-To: <258571.rc1345486994@nixpkgs.nixlore.dev>
References: <258571@nixpkgs.nixlore.dev> <258571.rc1345486994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258571#discussion_r1345554397
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -653,18 +653,48 @@ fi
> [...]
> +    # this may break some post-switch scripts. However keep in mind that this
> +    # may be dangerous in remote access (e.g. SSH).
> +    if [[ -n "$NIXOS_IGNORE_SYSTEMD_RUN" ]]; then
> +        log "warning: skipping systemd-run since NIXOS_IGNORE_SYSTEMD_RUN is set. This environment variable will be ignored in the future"
> +        cmd=()
> +    elif ! targetHostCmd "${cmd[@]}" true &>/dev/null; then
> +        logVerbose "Skipping systemd-run to switch configuration since it is not working in target host."
> +        cmd=()

Done.
