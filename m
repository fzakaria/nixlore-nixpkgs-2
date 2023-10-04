From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: run activation inside systemd-run
Date: Wed, 04 Oct 2023 11:06:27 +0000
Message-ID: <258571.rc1345615326@nixpkgs.nixlore.dev>
In-Reply-To: <258571.rc1345486994@nixpkgs.nixlore.dev>
References: <258571@nixpkgs.nixlore.dev> <258571.rc1345486994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258571#discussion_r1345615326
X-GitHub-Login: roberth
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


I think we should clean the environment for consistency with `systemd-run`.
`switch-to-configuration` will set `PATH`.

A first approximation would be

```suggestion
        cmd=("env" "-i" "LOCALE_ARCHIVE=$LOCALE_ARCHIVE")
```

However, I don't know what `systemd-run` preserves and/or loads.
