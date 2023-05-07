From: "mklca" <mklca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/config/swap: improve randomEncrytion
Date: Sun, 07 May 2023 15:57:55 +0000
Message-ID: <230153.rc1186876713@nixpkgs.nixlore.dev>
In-Reply-To: <230153.rc1186459191@nixpkgs.nixlore.dev>
References: <230153@nixpkgs.nixlore.dev> <230153.rc1186459191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230153#discussion_r1186876713
X-GitHub-Login: mklca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/swap.nix b/nixos/modules/config/swap.nix
> @@ -247,7 +275,12 @@ in
>                  ''}
>                  ${optionalString sw.randomEncryption.enable ''
>                    cryptsetup plainOpen -c ${sw.randomEncryption.cipher} -d ${sw.randomEncryption.source} \
> -                    ${optionalString sw.randomEncryption.allowDiscards "--allow-discards"} ${sw.device} ${sw.deviceName}
> +                '' + concatLines (filter (s: s != "") [

Managed to remove the `filter`, although `concatStringsSep` itself doesn't directly enjoy consuming lists so that trades the `filter` for a `flatten` which at least is a little simpler. It turned out that `concatMapStrings` was the right way to go after that since the continuing input mark needs to come after the last argument as well as between them.
