From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: run activation inside systemd-run
Date: Tue, 03 Oct 2023 12:54:15 +0000
Message-ID: <258571.rc1344055744@nixpkgs.nixlore.dev>
In-Reply-To: <258571.patch.ecd89093e178@nixpkgs.nixlore.dev>
References: <258571@nixpkgs.nixlore.dev> <258571.patch.ecd89093e178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258571#discussion_r1344055744
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -653,18 +653,45 @@ fi
> [...]
> +    # You may also want to explicitly set NIXOS_IGNORE_SYSTEMD_RUN environment
> +    # variable, since systemd-run runs inside an isolated environment and
> +    # this may break some post-switch scripts. However keep in mind that this
> +    # may be dangerous in remote access (e.g. SSH).
> +    if [[ -z "$NIXOS_IGNORE_SYSTEMD_RUN" ]] && targetHostCmd "${cmd[@]}" true &>/dev/null; then
> +        logVerbose "Using systemd-run to switch the configuration."
> +    else
> +        logVerbose "Skipping systemd-run to switch configuration since it is not working in target host or NIXOS_IGNORE_SYSTEMD_RUN env is set."

I think this should be a warning, because this option is not sustainable in the long run.
We can burden neither users nor maintainers with this distinction, so it should only exist as an escape hatch for a limited time. (A year?)
Scripts that relied on this should be fixed.
