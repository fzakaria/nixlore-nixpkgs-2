From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux: assorted build cleanups
Date: Thu, 18 Aug 2022 10:45:37 +0000
Message-ID: <187252.rc948977637@nixpkgs.nixlore.dev>
In-Reply-To: <187252.patch.5f45f2506d19@nixpkgs.nixlore.dev>
References: <187252@nixpkgs.nixlore.dev> <187252.patch.5f45f2506d19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187252#discussion_r948977637
X-GitHub-Login: viraptor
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

If I understand correctly, this replaces `INSTALLKERNEL=...`. Is there a reason this is better? It feels like setting HOME because something else somewhere expects the path to be just right is very brittle. On the other hand `INSTALLKERNEL=${installkernel}` seems pretty explicit.
