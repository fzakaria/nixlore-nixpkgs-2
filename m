From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-vscode.cpptools: fix wrapping of OpenDebugAD7
Date: Mon, 03 Jan 2022 15:50:06 +0000
Message-ID: <151228.rc777556447@nixpkgs.nixlore.dev>
In-Reply-To: <151228.patch.5285ac02c57b@nixpkgs.nixlore.dev>
References: <151228@nixpkgs.nixlore.dev> <151228.patch.5285ac02c57b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151228#discussion_r777556447
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/cpptools/default.nix b/pkgs/misc/vscode-extensions/cpptools/default.nix
> @@ -73,20 +71,19 @@ vscode-utils.buildVscodeMarketplaceExtension rec {
> [...]
> -    # Patching  cpptools and cpptools-srv
> -    elfInterpreter="$(cat $NIX_CC/nix-support/dynamic-linker)"
> -    patchelf --set-interpreter "$elfInterpreter" ./bin/cpptools
> -    patchelf --set-interpreter "$elfInterpreter" ./bin/cpptools-srv
> +    # Patching binaries
>      chmod a+x ./bin/cpptools{-srv,}
> +    chmod a+x ./debugAdapters/bin/OpenDebugAD7
> +    patchelf --replace-needed liblttng-ust.so.0 liblttng-ust.so.1 ./debugAdapters/bin/libcoreclrtraceptprovider.so

It might be better if we fed the required version here as a solib 1 is not backward compatible with solib 0 which might lead to crashes (I previously confirmed this looking at upstream code) if one of the incompatible symbol is used.

See:

- <https://github.com/NixOS/nixpkgs/issues/137314#issuecomment-933952651>

- <https://github.com/NixOS/nixpkgs/blob/8b172178c8407aaed506753374400c7b70df0850/pkgs/misc/vscode-extensions/python/default.nix#L23>

However, as doing so seem to be spread in multiple packages and that you validated that the extension works, we should only do this later in a separate PR fixing all derivations.
