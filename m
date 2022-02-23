From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] desktopToDarwinBundle: fix squircle icons
Date: Wed, 23 Feb 2022 16:42:39 +0000
Message-ID: <161003.rc813094249@nixpkgs.nixlore.dev>
In-Reply-To: <161003.patch.30a09ae9ac11@nixpkgs.nixlore.dev>
References: <161003@nixpkgs.nixlore.dev> <161003.patch.30a09ae9ac11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161003#discussion_r813094249
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/make-darwin-bundle/write-darwin-bundle.nix b/pkgs/build-support/make-darwin-bundle/write-darwin-bundle.nix
> @@ -4,33 +4,33 @@ let
> [...]
> -    readonly name="$2"
> -    readonly exec="$3"
> -    iconPlistArray=""
> -
> -    for icon in "$prefix/Applications/$name.app/Contents/Resources"/*; do
> -        iconPlistArray="$iconPlistArray</string><string>"$(basename "$icon")""
> -    done
> +    readonly prefix=$1

Any reason these have been de-quoted?  Perhaps my bash-foo isn't up to scratch but wouldn't this be needed for args that contain spaces?
