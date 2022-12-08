From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] stdenv: support opt-in __structuredAttrs
Date: Thu, 08 Dec 2022 18:46:03 +0000
Message-ID: <175649.rc1043704372@nixpkgs.nixlore.dev>
In-Reply-To: <175649.patch.adc8900df175@nixpkgs.nixlore.dev>
References: <175649@nixpkgs.nixlore.dev> <175649.patch.adc8900df175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175649#discussion_r1043704372
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
> @@ -87,7 +87,7 @@ let
>      else if targetPlatform.isDarwin                   then "/usr/lib/dyld"
>      else if targetPlatform.isFreeBSD                  then "/libexec/ld-elf.so.1"
>      else if lib.hasSuffix "pc-gnu" targetPlatform.config then "ld.so.1"
> -    else null;
> +    else "";

This is not a general pattern, is it? Having more to do with good bash style, perhaps setting `set -u` at some point? (Treat unset as error)

It would be very useful to have a small section in the manual about upgrading a derivation to structured attrs.
