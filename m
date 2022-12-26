From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf: wrap 'perl' in scripts with LOCALE_ARCHIVE
Date: Mon, 26 Dec 2022 05:51:11 +0000
Message-ID: <207078.rc1057078479@nixpkgs.nixlore.dev>
In-Reply-To: <207078.rc1057012655@nixpkgs.nixlore.dev>
References: <207078@nixpkgs.nixlore.dev> <207078.rc1057012655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207078#discussion_r1057078479
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fzf/default.nix b/pkgs/tools/misc/fzf/default.nix
> @@ -1,12 +1,27 @@
> [...]
>  }:
> +
> +let
> +  # on Linux, wrap perl in the bash completion scripts with the glibc locales,
> +  # so that using the shell completion (ctrl+r, etc) doesn't result in ugly
> +  # warnings on non-nixos machines
> +  ourPerl = if stdenv.isDarwin then perl else (
> +    pkgs.writers.writeBashBin "perl" ''

Also why use `writeBashBin` (which only seems be used in a couple of places in the repo) + `runtimeShell` instead of `writeShellScript`?
