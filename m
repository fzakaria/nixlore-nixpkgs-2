From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/security/wrappers: simplifications and a fix for #98863
Date: Tue, 08 Nov 2022 11:10:57 +0000
Message-ID: <199599.rc1016478121@nixpkgs.nixlore.dev>
In-Reply-To: <199599.rc1015540214@nixpkgs.nixlore.dev>
References: <199599@nixpkgs.nixlore.dev> <199599.rc1015540214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199599#discussion_r1016478121
X-GitHub-Login: robryk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/wrapper.nix b/nixos/modules/security/wrappers/wrapper.nix
> @@ -8,6 +8,7 @@ stdenv.mkDerivation {
>    hardeningEnable = [ "pie" ];
>    CFLAGS = [
>      ''-DWRAPPER_DIR="${parentWrapperDir}"''
> +    ''-DSOURCE_PROG="${sourceProg}"''

BTW. It might not have been obvious, but the "state before cca2e1155617304b5bcb3457309983cf8e99b067" was the state in a middle of a PR (d8ecd5eb0d30c3dc302e336755a4a1d6d0cb1ba4 comes from the same PR #16654, which wasn't squashed).
