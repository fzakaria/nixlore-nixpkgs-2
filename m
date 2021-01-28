From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.darling: fix build on case-insensitive filesystems
Date: Thu, 28 Jan 2021 23:04:00 +0000
Message-ID: <110685.rc566467394@nixpkgs.nixlore.dev>
In-Reply-To: <110685.rc566231513@nixpkgs.nixlore.dev>
References: <110685@nixpkgs.nixlore.dev> <110685.rc566231513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110685#discussion_r566467394
X-GitHub-Login: r-burns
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

I think this header was added in SDK 10.13. Compare:
https://github.com/linxun45/MacOSX-SDKs/tree/aea47c83334af9c27dc57c49ca268723ef5e6349/MacOSX10.12.sdk/usr/include/os
vs
https://github.com/linxun45/MacOSX-SDKs/tree/aea47c83334af9c27dc57c49ca268723ef5e6349/MacOSX10.13.sdk/usr/include/os
