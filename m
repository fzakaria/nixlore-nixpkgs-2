From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: run activation inside systemd-run
Date: Tue, 03 Oct 2023 09:09:29 +0000
Message-ID: <258571.rc1343773707@nixpkgs.nixlore.dev>
In-Reply-To: <258571.rc1343578909@nixpkgs.nixlore.dev>
References: <258571@nixpkgs.nixlore.dev> <258571.rc1343578909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258571#discussion_r1343773707
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -653,18 +653,41 @@ fi
> [...]
> +    # Using systemd-run here to protect against PTY failures/network
> +    # disconnections during rebuild.
> +    # See: https://github.com/NixOS/nixpkgs/issues/39118
> +    cmd=(
> +        "systemd-run"
> +        "-E" "LOCALE_ARCHIVE"
> +        "-E" "NIX_PATH"
> +        "-E" "PATH"

I think this is also not actually needed, let me double check.
