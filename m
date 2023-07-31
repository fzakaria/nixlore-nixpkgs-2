From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/{dcgm,prometheus.exporters.dcgm}: init
Date: Mon, 31 Jul 2023 01:05:42 +0000
Message-ID: <246253.rc1278656904@nixpkgs.nixlore.dev>
In-Reply-To: <246253.patch.7e79ed2fed6c@nixpkgs.nixlore.dev>
References: <246253@nixpkgs.nixlore.dev> <246253.patch.7e79ed2fed6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246253#discussion_r1278656904
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/builder.sh b/pkgs/os-specific/linux/nvidia-x11/builder.sh
> @@ -163,6 +165,15 @@ installPhase() {
> [...]
>  
> +    # Test for, and install, the NSCQ libraries.
> +    echo "Checking for NSCQ libraries..."
> +    echo "The variable libnvidia_nscq is: ${libnvidia_nscq-}"
> +    if [ -d "${libnvidia_nscq-}" ]; then
> +        echo "Installing NSCQ libraries..."
> +        cp "$libnvidia_nscq"/*.so* "$out"/lib/
> +        echo "Installing NSCQ libraries... done"

This file seems to use both 2- and 4-width tabs :(
