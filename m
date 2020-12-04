From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3Packages.pyobjc: Reinit
Date: Fri, 04 Dec 2020 04:02:02 +0000
Message-ID: <102306.rc535819622@nixpkgs.nixlore.dev>
In-Reply-To: <102306.patch.49536da5ef0d@nixpkgs.nixlore.dev>
References: <102306@nixpkgs.nixlore.dev> <102306.patch.49536da5ef0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102306#discussion_r535819622
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk/default.nix b/pkgs/os-specific/darwin/apple-sdk/default.nix
> @@ -106,6 +106,8 @@ let
>            cp -R "${sdk.out}/Library/Frameworks/$name.framework/Versions/$current/Headers" .
>          fi
>  
> +        ln -s -L "/System/Library/Frameworks/$nested_path/Versions/$current/$name"

This is bringing back the impure symlinks to system frameworks that no longer exist on Big Sur, and in combination with  "apple-sdk: only try to copy tbd files if they exist", this is almost completely reverting Big Sur support.
