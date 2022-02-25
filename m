From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixStatic: make relocatable
Date: Fri, 25 Feb 2022 13:35:49 +0000
Message-ID: <161812.rc814772183@nixpkgs.nixlore.dev>
In-Reply-To: <161812.rc814733634@nixpkgs.nixlore.dev>
References: <161812@nixpkgs.nixlore.dev> <161812.rc814733634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161812#discussion_r814772183
X-GitHub-Login: Mic92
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

I think the goal was to have only a single executable that can be deployed. And you point to issues that can be caused by this? Otherwise I think there might be different usecases of static builds and we could make it configurable.
