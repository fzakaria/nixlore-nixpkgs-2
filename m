From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: use SRI hash format
Date: Wed, 08 Jun 2022 00:53:07 +0000
Message-ID: <176493.rc891821479@nixpkgs.nixlore.dev>
In-Reply-To: <176493.rc891748822@nixpkgs.nixlore.dev>
References: <176493@nixpkgs.nixlore.dev> <176493.rc891748822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176493#discussion_r891821479
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
> @@ -60,12 +69,12 @@ stdenv.mkDerivation (rec {
> [...]
> -  '' + (optionalString (stdenv.hostPlatform.libc == "musl") (lib.concatStringsSep "\n" [
> +  '' + (lib.optionalString (stdenv.hostPlatform.libc == "musl") (lib.concatStringsSep "\n" [
>      ''
>        echo "int main() { return 77; }" > gnulib-tests/test-parse-datetime.c
>        echo "int main() { return 77; }" > gnulib-tests/test-getlogin.c
>      ''
> -  ])) + (optionalString stdenv.isAarch64 ''
> +  ])) + (lib.optionalString stdenv.isAarch64 ''

I merely kept them.
