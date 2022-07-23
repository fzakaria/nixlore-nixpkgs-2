From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xp-pen-deco-01-v2-driver: init at 3.2.3.220323-1
Date: Sat, 23 Jul 2022 09:39:43 +0000
Message-ID: <182218.rc928103002@nixpkgs.nixlore.dev>
In-Reply-To: <182218.rc928095084@nixpkgs.nixlore.dev>
References: <182218@nixpkgs.nixlore.dev> <182218.rc928095084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182218#discussion_r928103002
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/xp-pen-deco-01-v2-driver/default.nix b/pkgs/misc/drivers/xp-pen-deco-01-v2-driver/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    mkdir -p $out/{opt,bin}
> +    cp -r App/usr/lib/pentablet/{pentablet,resource.rcc,conf} $out/opt
> +    chmod +x $out/opt/pentablet
> +    cp -r App/lib $out/lib
> +    sed -i 's#usr/lib/pentablet#${dataDir}#g' $out/opt/pentablet
> +    makeWrapper $out/opt/pentablet $out/bin/xp-pen-deco-01-v2-driver \
> +      --run 'if [ "$EUID" -ne 0 ]; then echo "Please run as root."; exit 1; fi' \
> +      --run 'if [ ! -d /${dataDir} ]; then mkdir -p /${dataDir}; cp -r '$out'/opt/conf /${dataDir}; chmod u+w -R /${dataDir}; fi'

> Without the configuration, the binary does in fact launch, but it is completely nonfunctional (it gets stuck on the "Please connect device" screen).

Ah, alright 👍

> I'm not entirely sure that this should be a NixOS module, since the configuration includes stuff like 2,766 lines of INI that specify all of the different translations of every text in the UI.

The nixos module could also just install the file from this packages output to `/var/...`, instead of exposing configuration options.
