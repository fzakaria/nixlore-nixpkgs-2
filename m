From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audit: fix static linking
Date: Tue, 12 Jan 2021 14:01:34 +0000
Message-ID: <109112.rc555790069@nixpkgs.nixlore.dev>
In-Reply-To: <109112.patch.c938459ce0e8@nixpkgs.nixlore.dev>
References: <109112@nixpkgs.nixlore.dev> <109112.patch.c938459ce0e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109112#discussion_r555790069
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

I would be more comfortable if this would be a patch to easily notice when code around it changes.
