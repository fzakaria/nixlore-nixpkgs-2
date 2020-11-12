From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] darwin (Big Sur): tbd based stdenv
Date: Thu, 12 Nov 2020 07:59:32 +0000
Message-ID: <98541.rc521902385@nixpkgs.nixlore.dev>
In-Reply-To: <98541.rc521850679@nixpkgs.nixlore.dev>
References: <98541@nixpkgs.nixlore.dev> <98541.rc521850679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98541#discussion_r521902385
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk/default.nix b/pkgs/os-specific/darwin/apple-sdk/default.nix
> @@ -80,21 +94,28 @@ let
> [...]
>          elif [ -d "${sdk.out}/Library/Frameworks/$name.framework/Versions/$current/Headers" ]; then
>            current="$(readlink "/System/Library/Frameworks/$name.framework/Versions/Current")"
>            cp -R "${sdk.out}/Library/Frameworks/$name.framework/Versions/$current/Headers" .
>          fi
> -        ln -s -L "/System/Library/Frameworks/$nested_path/Versions/$current/$name"
> +
> +        local tbd_source=${darwin-stubs}/System/Library/Frameworks/$nested_path/Versions/$current
> +        if [ "${name}" != "Kernel" ]; then

The Kernel doesn't have a framework / .tbd component. Added a comment.
