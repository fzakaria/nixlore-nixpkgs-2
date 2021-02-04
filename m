From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [A rather critical bugfix] fetchzip: fix `extraPostFetch` concatenation
Date: Thu, 04 Feb 2021 16:38:43 +0000
Message-ID: <111932.c773443319@nixpkgs.nixlore.dev>
In-Reply-To: <111932@nixpkgs.nixlore.dev>
References: <111932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111932#issuecomment-773443319
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MetaDark We don't call chmod from stdenv, and from other fetchers:
```
# ag chmod pkgs/stdenv/generic 
pkgs/stdenv/generic/setup.sh
726:    if [ -e "$output" ]; then chmod +w "$output"; fi
911:        chmod -R u+w -- "$sourceRoot"
1108:        if [ -e "${!output}" ]; then chmod -R u+w "${!output}"; fi
# ag chmod pkgs/build-support/fetch*
pkgs/build-support/fetchcvs/builder.sh
5:chmod +x ssh

pkgs/build-support/fetchdocker/fetchdocker-builder.sh
27:chmod +x "${out}/compositeImage.sh"

pkgs/build-support/fetchurl/builder.sh
61:      chmod +x $downloadedFile
```

The relevant code to set the permissions is in Nix
https://github.com/NixOS/nix/blob/488a826842296c9c2933fb53cc884ed8518f9110/src/libstore/local-store.cc#L457-L489

But that is not called until we check for suspicious permissions on $out itself
https://github.com/NixOS/nix/blob/b19aec7eeb8353be6c59b2967a511a5072612d99/src/libstore/build/derivation-goal.cc#L3001-L3016
This, however, doesn't prevent something messing with subdirectories of $out.

If I see this correctly, we could replace `chmod -R a-w "$out"; chmod u+w "$out"` with just `chmod 755 "$out"` and perhaps do that before or right after unpack.
