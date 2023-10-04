From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: run activation inside systemd-run
Date: Wed, 04 Oct 2023 09:19:40 +0000
Message-ID: <258571.rc1345481867@nixpkgs.nixlore.dev>
In-Reply-To: <258571.patch.ecd89093e178@nixpkgs.nixlore.dev>
References: <258571@nixpkgs.nixlore.dev> <258571.patch.ecd89093e178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258571#discussion_r1345481867
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -653,18 +653,48 @@ fi
> [...]
> +    # You may also want to explicitly set NIXOS_IGNORE_SYSTEMD_RUN environment
> +    # variable, since systemd-run runs inside an isolated environment and
> +    # this may break some post-switch scripts. However keep in mind that this
> +    # may be dangerous in remote access (e.g. SSH).
> +    if [[ -n "$NIXOS_IGNORE_SYSTEMD_RUN" ]]; then
> +        log "warning: skipping systemd-run since NIXOS_IGNORE_SYSTEMD_RUN is set. This environment variable will be ignored in the future"
> +        cmd=()
> +    elif ! targetHostCmd "${cmd[@]}" true &>/dev/null; then

When using `--target-host`, this is an extra ssh roundtrip that could be avoided if we make `switch-to-configuration` responsible for re-execing itself in `systemd-run` - ie move all the new logic into that command (or a custom wrapper for it).
