From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openafs: 1.6.23 -> 1.6.24, mark broken due to EOL
Date: Wed, 01 Jul 2020 14:45:00 +0000
Message-ID: <91938.rc448414553@nixpkgs.nixlore.dev>
In-Reply-To: <91938.patch.b3c794d610b9@nixpkgs.nixlore.dev>
References: <91938@nixpkgs.nixlore.dev> <91938.patch.b3c794d610b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91938#discussion_r448414553
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/openafs/1.6/module.nix b/pkgs/servers/openafs/1.6/module.nix
> @@ -70,8 +70,7 @@ in stdenv.mkDerivation {
>      license = licenses.ipl10;
>      platforms = platforms.linux;
>      maintainers = [ maintainers.maggesi maintainers.spacefrogg ];
> -    broken = versionOlder kernel.version "3.18" || builtins.compareVersions kernel.version "5.0" >= 0
> -             || stdenv.targetPlatform.isAarch64;
> +    broken = true;

Maybe add a comment on why this is marked as broken here?
