From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mesa.drivers: Convert hard links to symlinks
Date: Fri, 18 Feb 2022 10:13:33 +0000
Message-ID: <160267.rc809860956@nixpkgs.nixlore.dev>
In-Reply-To: <160267.patch.f5f9b6af9d20@nixpkgs.nixlore.dev>
References: <160267@nixpkgs.nixlore.dev> <160267.patch.f5f9b6af9d20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160267#discussion_r809860956
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -233,6 +234,9 @@ self = stdenv.mkDerivation {
>        fi
>      done
>  
> +    # NAR doesn't support hard links, so convert them to symlinks.
> +    ${jdupes}/bin/jdupes -Hlr "$drivers"

Since I (and probably others) don't really know all the options:
```suggestion
    ${jdupes}/bin/jdupes --hard-links --link-soft --recurse "$drivers"
```
