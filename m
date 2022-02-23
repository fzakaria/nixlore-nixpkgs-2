From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] desktopToDarwinBundle: fix squircle icons
Date: Wed, 23 Feb 2022 17:06:57 +0000
Message-ID: <161003.rc813119033@nixpkgs.nixlore.dev>
In-Reply-To: <161003.rc813094249@nixpkgs.nixlore.dev>
References: <161003@nixpkgs.nixlore.dev> <161003.rc813094249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161003#discussion_r813119033
X-GitHub-Login: reckenrode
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

Assignments don’t requiring quoting in Bash, so for consistency with the other changes.
