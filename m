From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-tools: 31.0.3p1 -> 33.0.3
Date: Wed, 02 Nov 2022 22:53:23 +0000
Message-ID: <196144.rc1012362917@nixpkgs.nixlore.dev>
In-Reply-To: <196144.rc1003646721@nixpkgs.nixlore.dev>
References: <196144@nixpkgs.nixlore.dev> <196144.rc1003646721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196144#discussion_r1012362917
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/android-tools/default.nix b/pkgs/tools/misc/android-tools/default.nix
> @@ -9,11 +9,11 @@ in
> [...]
>    pname = "android-tools";
> -  version = "31.0.3p1";
> +  version = "33.0.3";
>  
>    src = fetchurl {
>      url = "https://github.com/nmeum/android-tools/releases/download/${version}/android-tools-${version}.tar.xz";
> -    sha256 = "1f2svy381r798hjinrc2xiwz13gkkqxfill343zvv8jqkn8rzxhf";
> +    sha256 = "sha256-jOF02reB1d69Ke0PllciMfd3vuGbjvPBZ+M9PqdnC8U=";

I should've been more clear. `sha256-jOF02reB1d69Ke0PllciMfd3vuGbjvPBZ+M9PqdnC8U=` is a SRI hash. The string itself includes the algorithm that is used for the hash.
These kinds of hashes are meant for `hash =` attributes.
`sha256 = ` should include a sha256 hash (one without the `sha256-` prefix). Apparently a SRI hash is also allowed, but it seems strange to use it for `sha256 = ` attributes.

See https://nixos.wiki/wiki/Nix_Hash#Usage, where the examples shows a SRI hash for the `hash` attribute and a sha256 hash for the `sha256` attribute.

So my suggestion is to use:

```
hash = "sha256-jOF02reB1d69Ke0PllciMfd3vuGbjvPBZ+M9PqdnC8U=";
```

or

```
sha256 = "jOF02reB1d69Ke0PllciMfd3vuGbjvPBZ+M9PqdnC8U=";
```
One isn't better than the other, but mixing the two seemed a bit strange.

Sorry I wasn't clear before and to make a 'discussion' out of a minor thing.
