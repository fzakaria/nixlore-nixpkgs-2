From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/security/wrappers: simplifications and a fix for #98863
Date: Tue, 08 Nov 2022 00:02:06 +0000
Message-ID: <199599.rc1016014970@nixpkgs.nixlore.dev>
In-Reply-To: <199599.rc1015540214@nixpkgs.nixlore.dev>
References: <199599@nixpkgs.nixlore.dev> <199599.rc1015540214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199599#discussion_r1016014970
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

https://github.com/NixOS/nixpkgs/pull/16654#discussion_r97961889 seems to be arguing for a single wrapper, so that it's more likely that it's cached. @7c6f434c do you still think that the wrapper being same for each suid/sgid/setcap binary is important?
