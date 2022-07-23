From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xp-pen-deco-01-v2-driver: init at 3.2.3.220323-1
Date: Sat, 23 Jul 2022 08:10:58 +0000
Message-ID: <182218.rc928095084@nixpkgs.nixlore.dev>
In-Reply-To: <182218.r1048514105@nixpkgs.nixlore.dev>
References: <182218@nixpkgs.nixlore.dev> <182218.r1048514105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182218#discussion_r928095084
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

Does the binary run at all without it? If i recall correctly the existing `pentablet-driver` package does.

In my opinion this should be apart of a nixos module instead, that would take care of removing the file if the user uninstalls the driver, and updating when we update this package.
