From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixStatic: make relocatable
Date: Fri, 25 Feb 2022 15:54:09 +0000
Message-ID: <161812.rc814883686@nixpkgs.nixlore.dev>
In-Reply-To: <161812.rc814733634@nixpkgs.nixlore.dev>
References: <161812@nixpkgs.nixlore.dev> <161812.rc814733634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161812#discussion_r814883686
X-GitHub-Login: zimbatm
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

Ideally, the sandbox shell would be part of the nix binary itself. Or be part of the derivation closure as a dependency. I think there is more work to be done down the line here.

Another aspect is that if a project doesn't build, as long as /bin/sh is POSIX compatible, this is really a bug of the project itself.
