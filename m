From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: use optionalString instead of 'then ""'
Date: Sun, 02 Jul 2023 17:03:08 +0000
Message-ID: <239624.rc1249633995@nixpkgs.nixlore.dev>
In-Reply-To: <239624.rc1241722114@nixpkgs.nixlore.dev>
References: <239624@nixpkgs.nixlore.dev> <239624.rc1241722114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239624#discussion_r1249633995
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/cgminer.nix b/nixos/modules/services/misc/cgminer.nix
> @@ -11,7 +11,7 @@ let
>      mapAttrsToList (n: v: ''"${n}": "${(concatStringsSep "," (map convType v))}"'')
>        (foldAttrs (n: a: [n] ++ a) [] cfg.hardware);
>    mergedConfig = with builtins;
> -    mapAttrsToList (n: v: ''"${n}":  ${if isBool v then "" else ''"''}${convType v}${if isBool v then "" else ''"''}'')
> +    mapAttrsToList (n: v: ''"${n}":  ${if isBool v then (convType v) else ''"${convType v}"''}'')

i am applying your suggestions. and will squash before merging.
