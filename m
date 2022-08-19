From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux: assorted build cleanups
Date: Fri, 19 Aug 2022 18:11:34 +0000
Message-ID: <187252.rc950452283@nixpkgs.nixlore.dev>
In-Reply-To: <187252.rc948977637@nixpkgs.nixlore.dev>
References: <187252@nixpkgs.nixlore.dev> <187252.rc948977637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187252#discussion_r950452283
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -189,14 +190,16 @@ let
> [...]
>        ++ optional installsFirmware "INSTALL_FW_PATH=$(out)/lib/firmware"
>        ++ optionals buildDTBs ["dtbs_install" "INSTALL_DTBS_PATH=$(out)/dtbs"];
>  
>        preInstall = ''
>          installFlagsArray+=("-j$NIX_BUILD_CORES")
> +
> +        # the install scripts expect to find installkernel in ~/bin/installkernel
> +        export HOME=${installkernel}

Could we make this a bit clearer by adding the reasoning in the comment, also linking to e.g. the current LTS's `installkernel` usage as an example of why this is needed? I'm betting in 1+ year the next person looking into this will be confused too :).

Note that because of legacy kernel requirements, I agree that this solution is not too bad, since it is all executing under the context of a single derivation build.
