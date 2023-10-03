From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: run activation inside systemd-run
Date: Tue, 03 Oct 2023 19:11:45 +0000
Message-ID: <258571.rc1344606375@nixpkgs.nixlore.dev>
In-Reply-To: <258571.rc1344055744@nixpkgs.nixlore.dev>
References: <258571@nixpkgs.nixlore.dev> <258571.rc1344055744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258571#discussion_r1344606375
X-GitHub-Login: ElvishJerricco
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

@roberth What do you mean? We *can't* use `systemd-run` in a chroot, so this has to stay if we want to be able to `nixos-rebuild` in a `nixos-enter`.
