From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11: #127693
Date: Fri, 06 Aug 2021 05:41:21 +0000
Message-ID: <127711.rc683961823@nixpkgs.nixlore.dev>
In-Reply-To: <127711@nixpkgs.nixlore.dev>
References: <127711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127711#discussion_r683961823
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/builder.sh b/pkgs/os-specific/linux/nvidia-x11/builder.sh
> @@ -56,6 +56,17 @@ installPhase() {
> [...]
> +        sed -E 's#(PATH=).*#\1"$PATH"#' systemd/nvidia-sleep.sh > nvidia-sleep.sh.fixed
> +        install -Dm755 nvidia-sleep.sh.fixed $out/bin/nvidia-sleep.sh
> +    fi
> +
> +    if [ -e systemd/system-sleep/nvidia ]; then
> +        sed -E "s#/usr(/bin/nvidia-sleep.sh)#$out\\1#" systemd/system-sleep/nvidia > nvidia.fixed
> +        install -Dm755 nvidia.fixed $out/lib/systemd/system-sleep/nvidia
> +    fi

This has landed in 3f4bb8ff5a8da1d5b2407e0d6cfb2acfc5bb7f90
