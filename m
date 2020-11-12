From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] darwin (Big Sur): tbd based stdenv
Date: Thu, 12 Nov 2020 05:35:39 +0000
Message-ID: <98541.rc521850679@nixpkgs.nixlore.dev>
In-Reply-To: <98541.patch.7e49fb6592a6@nixpkgs.nixlore.dev>
References: <98541@nixpkgs.nixlore.dev> <98541.patch.7e49fb6592a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98541#discussion_r521850679
X-GitHub-Login: angerman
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

Why do we explicitly exclude `Kernel`? Should we codify this as a comment?
