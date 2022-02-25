From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixStatic: make relocatable
Date: Fri, 25 Feb 2022 12:36:41 +0000
Message-ID: <161812.rc814733634@nixpkgs.nixlore.dev>
In-Reply-To: <161812.patch.f3005fd118dd@nixpkgs.nixlore.dev>
References: <161812@nixpkgs.nixlore.dev> <161812.patch.f3005fd118dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161812#discussion_r814733634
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

not having a sandbox shell leads to very hard to debug build failures in my experience so it's a bit sad. Could we copy the shell to $out and somehow make a relative reference ?
