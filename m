From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/security/wrappers: simplifications and a fix for #98863
Date: Mon, 07 Nov 2022 15:09:44 +0000
Message-ID: <199599.rc1015540214@nixpkgs.nixlore.dev>
In-Reply-To: <199599.patch.ff204ca32b7b@nixpkgs.nixlore.dev>
References: <199599@nixpkgs.nixlore.dev> <199599.patch.ff204ca32b7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199599#discussion_r1015540214
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/wrapper.nix b/nixos/modules/security/wrappers/wrapper.nix
> @@ -8,6 +8,7 @@ stdenv.mkDerivation {
>    hardeningEnable = [ "pie" ];
>    CFLAGS = [
>      ''-DWRAPPER_DIR="${parentWrapperDir}"''
> +    ''-DSOURCE_PROG="${sourceProg}"''

Uhm, it seems this change is essentially reverting cca2e1155617304b5bcb3457309983cf8e99b067, so how the wrapper worked before ~2017. I'm not sure why it was changed to the way it is now, but I'm pretty sure it was done for a reason.
