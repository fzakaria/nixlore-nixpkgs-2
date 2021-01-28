From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.darling: fix build on case-insensitive filesystems
Date: Thu, 28 Jan 2021 16:28:28 +0000
Message-ID: <110685.rc566231513@nixpkgs.nixlore.dev>
In-Reply-To: <110685.patch.3600332cc14f@nixpkgs.nixlore.dev>
References: <110685@nixpkgs.nixlore.dev> <110685.patch.3600332cc14f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110685#discussion_r566231513
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/default.nix b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/default.nix
> @@ -31,9 +31,11 @@ appleDerivation {
> [...]
> -    cp ${darling.src}/src/libc/os/activity.h $out/include/os
> -    cp ${darling.src}/src/libc/os/log.h $out/include/os
> -    cp ${darling.src}/src/duct/include/os/trace.h $out/include/os
> +    (cd ${darling.src}/platform-include && (xargs -n1 echo | cpio -pdm --quiet $out/include) <<<"
> +      os/activity.h
> +      os/log.h
> +      os/trace.h
> +    ")

/nix/store/pawa4j5ywf0s0mm1khk8f45qx8qrj49v-Libsystem-1238.60.2-osx-10.12.6/include/os/trace.h:32:10: fatal error: 'os/trace_base.h' file not found
#include <os/trace_base.h>
         ^~~~~~~~~~~~~~~~~
