From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] desktopToDarwinBundle: fix squircle icons
Date: Wed, 23 Feb 2022 17:35:32 +0000
Message-ID: <161003.rc813145397@nixpkgs.nixlore.dev>
In-Reply-To: <161003.rc813096356@nixpkgs.nixlore.dev>
References: <161003@nixpkgs.nixlore.dev> <161003.rc813096356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161003#discussion_r813145397
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/make-darwin-bundle/write-darwin-bundle.nix b/pkgs/build-support/make-darwin-bundle/write-darwin-bundle.nix
> @@ -4,33 +4,33 @@ let
> [...]
>  ${pListText}
>  EOF
> 
> +  if [[ $squircle != 0 && $squircle != "false" ]]; then
> +    sed  "
> +      s|CFBundleIconFile|CFBundleIconFiles|;
> +      s|<string>$icon</string>|<array><string>$icon</string></array>|
> +    " -i "$prefix/Applications/$name.app/Contents/Info.plist"

I can push a change in a bit that refactors the plist path to its own variable.
