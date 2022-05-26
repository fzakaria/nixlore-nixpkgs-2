From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] coreutils: 9.0 -> 9.1
Date: Thu, 26 May 2022 11:17:06 +0000
Message-ID: <169046.rc882566023@nixpkgs.nixlore.dev>
In-Reply-To: <169046.patch.a9468b99ef2d@nixpkgs.nixlore.dev>
References: <169046@nixpkgs.nixlore.dev> <169046.patch.a9468b99ef2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169046#discussion_r882566023
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
> @@ -117,6 +117,10 @@ stdenv.mkDerivation (rec {
>  
>    NIX_LDFLAGS = optionalString selinuxSupport "-lsepol";
>    FORCE_UNSAFE_CONFIGURE = optionalString stdenv.hostPlatform.isSunOS "1";
> +  NIX_CFLAGS_COMPILE =
> +    # Work around a bogus warning in conjunction with musl.
> +    (optionalString stdenv.hostPlatform.isMusl "-Wno-error")
> +    + (optionalString stdenv.hostPlatform.isAndroid "-D__USE_FORTIFY_LEVEL=0");

Uh well, maybe musl on android doesn't make sense, but perhaps at least put an extra space in there?

Generally I tend to use lists, as those behave nicer:
```nix
{
  NIX_CFLAGS_COMPILE = optional stdenv.hostPlatform.isMusl "-Wno-error"
    ++ optional stdenv.hostPlatform.isAndroid "-D__USE_FORTIFY_LEVEL=0";
}
```
but I don't mind either way.  I should've written this example in the first place to make it clear what I suggest.
