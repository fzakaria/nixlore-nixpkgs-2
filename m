From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/config/swap: improve randomEncrytion
Date: Fri, 05 May 2023 20:02:13 +0000
Message-ID: <230153.rc1186459191@nixpkgs.nixlore.dev>
In-Reply-To: <230153.patch.445d7cae2aeb@nixpkgs.nixlore.dev>
References: <230153@nixpkgs.nixlore.dev> <230153.patch.445d7cae2aeb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230153#discussion_r1186459191
X-GitHub-Login: RaitoBezarius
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

you can get rid of the filter by just using `optional` rather than `optionalString` and perform `concatStringsSep "\n"` or similar I believe.
