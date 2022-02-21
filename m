From: "jdahm" <jdahm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Starship prompt failing to build on MacOs
Date: Mon, 21 Feb 2022 00:57:43 +0000
Message-ID: <160876.c1046370485@nixpkgs.nixlore.dev>
In-Reply-To: <160876@nixpkgs.nixlore.dev>
References: <160876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160876#issuecomment-1046370485
X-GitHub-Login: jdahm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dannyknows I had trouble using the version on nixpkgs `master` [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/misc/starship/default.nix#L16). I tried simply overridding `src` using something like
```
pkgs.starship.overrideAttrs (oldAttrs: { src = ...; })
```
but ran into other issues, since the `buildRustPackage` function requires some other hashes be updated as well.

The most straightforward solution I could come up with was to copy the derivation in `starship/default.nix` from before the latest change. You can see how I did this on my [`starship.nix`](https://github.com/jdahm/dotfiles/blob/master/pkgs/starship.nix) and import [here](https://github.com/jdahm/dotfiles/blob/master/home.nix#L3). Hope that helps you work around it!
