From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libarchive: backport fix for static linking
Date: Wed, 25 Jan 2023 10:31:20 +0000
Message-ID: <212540.rc1086463183@nixpkgs.nixlore.dev>
In-Reply-To: <212540.patch.201148d02bd1@nixpkgs.nixlore.dev>
References: <212540@nixpkgs.nixlore.dev> <212540.patch.201148d02bd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212540#discussion_r1086463183
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libarchive/default.nix b/pkgs/development/libraries/libarchive/default.nix
> @@ -118,4 +119,13 @@ stdenv.mkDerivation (finalAttrs: {
>    passthru.tests = {
>      inherit cmake nix samba;
>    };
> +} // lib.optionalAttrs stdenv.hostPlatform.isStatic {
> +  patches = [
> +    # fixes static linking; upstream in releases after 3.6.2
> +    # https://github.com/libarchive/libarchive/pull/1825 merged upstream
> +    (fetchpatch {

```suggestion
    (fetchpatch {
       name = "001-only-add-iconv-to-pc-file-if-needed.patch";
```
