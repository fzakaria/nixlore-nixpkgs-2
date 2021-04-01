From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchurl: check that `url` is a string
Date: Thu, 01 Apr 2021 21:41:49 +0000
Message-ID: <118283.c812187703@nixpkgs.nixlore.dev>
In-Reply-To: <118283@nixpkgs.nixlore.dev>
References: <118283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118283#issuecomment-812187703
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why did this not error earlier? The change is 11 months old.

----


I think the fix is correct and gets a LGTM from me but I am not quite happy with the trace yet.

```
error: `url` is not a string

       … while evaluating the attribute 'urls' of the derivation 'perl5.26-regex-fixes.patch'

       at /home/hotpi/src/nixpkgs4/pkgs/build-support/fetchurl/default.nix:124:3:

          123| stdenvNoCC.mkDerivation {
          124|   name =
             |   ^
          125|     if showURLs then "urls"

       … while evaluating the attribute 'patches' of the derivation 'intltool-0.51.0'

       at /home/hotpi/src/nixpkgs4/pkgs/stdenv/generic/make-derivation.nix:197:11:

          196|         // (lib.optionalAttrs (!(attrs ? name) && attrs ? pname && attrs ? version)) {
          197|           name = "${attrs.pname}-${attrs.version}";
             |           ^
          198|         } // (lib.optionalAttrs (stdenv.hostPlatform != stdenv.buildPlatform && !dontAddHostSuffix && (attrs ? name || (attrs ? pname && attrs ? version)))) {
```

Is it easily possible to point to the correct position? If not we just merge this.
