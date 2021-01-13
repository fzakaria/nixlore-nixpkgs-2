From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audit: fix static linking
Date: Wed, 13 Jan 2021 00:25:34 +0000
Message-ID: <109112.rc556183449@nixpkgs.nixlore.dev>
In-Reply-To: <109112.rc555790069@nixpkgs.nixlore.dev>
References: <109112@nixpkgs.nixlore.dev> <109112.rc555790069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109112#discussion_r556183449
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/audit/default.nix b/pkgs/os-specific/linux/audit/default.nix
> @@ -53,8 +53,56 @@ stdenv.mkDerivation rec {
> [...]
> +  # object files at command line.
> +  #
> +  # Still, this architecture is very strange and confusing.
> +  prePatch = let weak = "__attribute__((weak)) "; in ''
>      sed -i 's,#include <sys/poll.h>,#include <poll.h>\n#include <limits.h>,' audisp/audispd.c
> +
> +    cat << EOF >> auparse/auditd-config.c
> +    #pragma weak clear_config

If any of the symbols change and maybe a weak is no longer necessary or break things or whatever it wouldn't be noticed as easily. With a patch the build would fail if the surrounding changes.
