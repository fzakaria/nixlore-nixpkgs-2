From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrootd: fixes following PR 181010
Date: Mon, 25 Jul 2022 01:11:26 +0000
Message-ID: <181971.rc928343737@nixpkgs.nixlore.dev>
In-Reply-To: <181971.rc928334271@nixpkgs.nixlore.dev>
References: <181971@nixpkgs.nixlore.dev> <181971.rc928334271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181971#discussion_r928343737
X-GitHub-Login: ShamrockLee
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

Yes, since the `"$out/etc"` contents are managed manually (by the postInstall commands), not by the build tools.

However, if one day the upstream decides to put something to /etc through `make install`, we'll have to alter the Nix expression to keep the SYSCONFDIR as `"$out/etc"` and move `$out/etc` to `$out/etc.orig` afterward. That would also change the directory structure of the output.
