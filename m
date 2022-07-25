From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrootd: fixes following PR 181010
Date: Mon, 25 Jul 2022 00:23:45 +0000
Message-ID: <181971.rc928334271@nixpkgs.nixlore.dev>
In-Reply-To: <181971.patch.a0a50e064857@nixpkgs.nixlore.dev>
References: <181971@nixpkgs.nixlore.dev> <181971.patch.a0a50e064857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181971#discussion_r928334271
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/xrootd/default.nix b/pkgs/tools/networking/xrootd/default.nix
> @@ -68,10 +71,31 @@ stdenv.mkDerivation rec {
> [...]
> +
>    cmakeFlags = lib.optionals enableTests [
>      "-DENABLE_TESTS=TRUE"
>    ];
>  
> +  postFixup = lib.optionalString (externalEtc != null) ''
> +    mv "$out"/etc{,.orig}
> +    ln -s ${lib.escapeShellArg externalEtc} "$out/etc"

Can we set the `CMAKE_INSTALL_SYSCONFDIR` instead?
