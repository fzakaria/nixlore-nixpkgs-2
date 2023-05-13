From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unixbench: init at unstable-2023-04-12
Date: Sat, 13 May 2023 15:37:13 +0000
Message-ID: <231127.rc1193004822@nixpkgs.nixlore.dev>
In-Reply-To: <231127.rc1193002008@nixpkgs.nixlore.dev>
References: <231127@nixpkgs.nixlore.dev> <231127.rc1193002008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231127#discussion_r1193004822
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/unixbench/default.nix b/pkgs/development/tools/misc/unixbench/default.nix
> @@ -0,0 +1,103 @@
> [...]
> +    libGL
> +  ];
> +
> +  runtimeDependencies = [
> +    coreutils
> +    nettools
> +    glibc
> +    gcc

~I guess these should be prefixed with `pkgsHostHost`, if we really want to...uh...do that.~ (not generally needed) And for neutrality, `gcc` here should be `pkgsHostHost.stdenv.cc` (e.g. Clang on Darwin and some BSDs), and `glibc` should be `stdenv.cc.libc`.
