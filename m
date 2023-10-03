From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: run activation inside systemd-run
Date: Tue, 03 Oct 2023 09:08:35 +0000
Message-ID: <258571.rc1343772534@nixpkgs.nixlore.dev>
In-Reply-To: <258571.rc1343569488@nixpkgs.nixlore.dev>
References: <258571@nixpkgs.nixlore.dev> <258571.rc1343569488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258571#discussion_r1343772534
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -653,18 +653,41 @@ fi
> [...]
>  if [[ "$action" = switch || "$action" = boot || "$action" = test || "$action" = dry-activate ]]; then
> +    # Using systemd-run here to protect against PTY failures/network
> +    # disconnections during rebuild.
> +    # See: https://github.com/NixOS/nixpkgs/issues/39118
> +    cmd=(
> +        "systemd-run"
> +        "-E" "LOCALE_ARCHIVE"
> +        "-E" "NIX_PATH"

Good point. I actually extract those values from my `nixos-rebuild` wrapper (from #39118), and it needs there because of the build phase. But in this case not.
