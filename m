From: "holymonson" <holymonson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.darling: fix build on case-insensitive filesystems
Date: Fri, 29 Jan 2021 07:32:28 +0000
Message-ID: <110685.rc566627275@nixpkgs.nixlore.dev>
In-Reply-To: <110685.rc566231513@nixpkgs.nixlore.dev>
References: <110685@nixpkgs.nixlore.dev> <110685.rc566231513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110685#discussion_r566627275
X-GitHub-Login: holymonson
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

Here is a little complicated, `os/trace_base.h` required `os/availability.h` (not the one below, a new one), while the new `os/availability.h` required new `Availability.h` in `xnu` according to https://github.com/NixOS/nixpkgs/pull/110685#pullrequestreview-576682236 . We have to do it step by step to keep minimal change in each PR.

@veprbl would you review #109368 first? Then I will try making a pure xnu update, then darling.
