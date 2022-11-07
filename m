From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/security/wrappers: simplifications and a fix for #98863
Date: Mon, 07 Nov 2022 22:32:49 +0000
Message-ID: <199599.rc1015964373@nixpkgs.nixlore.dev>
In-Reply-To: <199599.rc1015540214@nixpkgs.nixlore.dev>
References: <199599@nixpkgs.nixlore.dev> <199599.rc1015540214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199599#discussion_r1015964373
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

Now I've looked at the other changes to wrappers around that time by the same fellow, and I can't see why that was done (at first I thought it was a prelude to deduplication, but deduplication wasn't done afterwards). Given the original author's lack of activity in nixos recently, would you consider it churlish to tag him and ask?

I'd like us to do try to investigate the reason (I'll try to spelunk more for it too; pointers are appreciated), but not to argue that an unknown reason must have existed and therefore continues to exist.

E: It seems that sadly all the mailing lists' archives I can see start at the very earliest in Apr 2017 and the IRC logs back from Freenode times seem to start in 2018 :/ Do you know of archives of where the communication would have taken place earlier?
