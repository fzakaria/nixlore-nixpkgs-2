From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libxslt: fix cross compilation
Date: Mon, 05 Sep 2022 14:14:41 +0000
Message-ID: <189766.rc962950946@nixpkgs.nixlore.dev>
In-Reply-To: <189766.rc962369546@nixpkgs.nixlore.dev>
References: <189766@nixpkgs.nixlore.dev> <189766.rc962369546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189766#discussion_r962950946
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxslt/default.nix b/pkgs/development/libraries/libxslt/default.nix
> @@ -52,6 +52,8 @@ stdenv.mkDerivation rec {
>      "--without-debugger"
>    ] ++ lib.optionals pythonSupport [
>      "--with-python=${python}"
> +  ] ++ lib.optionals (!pythonSupport) [
> +    "--without-python"

@OPNA2608 great catch!
