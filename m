From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtfm: init at 0.2.2
Date: Sat, 29 Jul 2023 03:52:58 +0000
Message-ID: <244326.rc1278228885@nixpkgs.nixlore.dev>
In-Reply-To: <244326.rc1278201572@nixpkgs.nixlore.dev>
References: <244326@nixpkgs.nixlore.dev> <244326.rc1278201572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244326#discussion_r1278228885
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rtfm/default.nix b/pkgs/applications/misc/rtfm/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +    ./patches/make.patch
> +
> +    # fixed docset path and gi libs directory names
> +    ./patches/friendly-docs-path.patch
> +
> +    # added chmod +w for copied docs to prevent error:
> +    # `Error opening file with mode 'wb': '.../style.css': Permission denied`
> +    ./patches/enable-write-permissions.patch

It happens because `rtfm` copies docs from nix derivation, but all files in nix-store are read-only, so at first we need to add write permissions to the copied file. This error is nix-specific, but it cannot break `rtfm` on other distros i think.
