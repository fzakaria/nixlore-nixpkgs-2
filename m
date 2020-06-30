From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkFont derivation for unified font packaging
Date: Tue, 30 Jun 2020 14:14:23 +0000
Message-ID: <91518.rc447716481@nixpkgs.nixlore.dev>
In-Reply-To: <91518.rc447697427@nixpkgs.nixlore.dev>
References: <91518@nixpkgs.nixlore.dev> <91518.rc447697427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91518#discussion_r447716481
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/mkfont.nix b/pkgs/build-support/mkfont.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +        install -v -m644 --target $fontdir -D "$filename"
> +      done
> +    done
> +  '';
> +  */
> +
> +  installPhase = ''

It's not, actually :) `eot` files are supported in Internet Explorer 6 to 11, but [no other browser whatsoever](https://caniuse.com/#feat=eot). IE9 (released 9 years ago) and upwards support OTF, TTF, and WOFF, so the only reason to ever ship eot files is compatibility with IE6 to IE8. I suspect that the packages that include `eot` files don't do so out of careful consideration.

I propose we omit `eot` files from nix packaging.

(Of course, decisions such as this should be annotated in `mkFont` to make it easy to discover for packagers who look up how things work, and also in the manual. The "needs documentation" tag definitely applies to PR, I'll try to get around to it so we have a better basis for discussion soon ;)
