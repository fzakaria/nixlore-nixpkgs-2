From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixStatic: make relocatable
Date: Tue, 24 Jan 2023 11:18:47 +0000
Message-ID: <161812.rc1085143815@nixpkgs.nixlore.dev>
In-Reply-To: <161812.rc814733634@nixpkgs.nixlore.dev>
References: <161812@nixpkgs.nixlore.dev> <161812.rc814733634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161812#discussion_r1085143815
X-GitHub-Login: Artturin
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

https://github.com/NixOS/nixpkgs/pull/212304
