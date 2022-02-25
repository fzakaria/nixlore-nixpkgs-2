From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixStatic: make relocatable
Date: Fri, 25 Feb 2022 17:45:20 +0000
Message-ID: <161812.rc814970416@nixpkgs.nixlore.dev>
In-Reply-To: <161812.rc814733634@nixpkgs.nixlore.dev>
References: <161812@nixpkgs.nixlore.dev> <161812.rc814733634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161812#discussion_r814970416
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/common.nix b/pkgs/tools/package-management/nix/common.nix
> @@ -157,7 +160,7 @@ stdenv.mkDerivation {
>    ] ++ lib.optionals (!atLeast24) [
>      # option was removed in 2.4
>      "--disable-init-state"
> -  ] ++ lib.optionals stdenv.isLinux [
> +  ] ++ lib.optionals (stdenv.isLinux && !enableStatic) [

> as long as /bin/sh is POSIX compatible, this is really a bug of the project itself.

I think it must be statically linked (the shared libraries it depends on are not brought into the sandbox)
