From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libexif: apply patches for CVE-2020-0196, CVE-2020-0452
Date: Sun, 08 Nov 2020 17:31:26 +0000
Message-ID: <103144.rc519454348@nixpkgs.nixlore.dev>
In-Reply-To: <103144.patch.52cf908e5f19@nixpkgs.nixlore.dev>
References: <103144@nixpkgs.nixlore.dev> <103144.patch.52cf908e5f19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103144#discussion_r519454348
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libexif/default.nix b/pkgs/development/libraries/libexif/default.nix
> @@ -11,6 +11,11 @@ stdenv.mkDerivation rec {
>      sha256 = "0mzndakdi816zcs13z7yzp7hj031p2dcyfq2p391r63d9z21jmy1";
>    };
>  
> +  patches = [

I'm able to apply `dee5dea213f4eafea12a2bd4999d7de526b02cf2` to `libexif-0_6_22-release`.
`9266d14b5ca4e29b970fa03272318e5f99386e06` doesn't apply out of the box, but should be solvable with something like this:

```
fetchpatch {
  url = ...;
  excludes = "NEWS";
  sha256 = ...;
}
```

I'd prefer to have these commits fetched via fetchpatch, so we don't have to maintain them in tree.
