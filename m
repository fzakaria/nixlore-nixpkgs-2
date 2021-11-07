From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Mark kernel modules as broken with incompatible kernel versions
Date: Sun, 07 Nov 2021 21:22:15 +0000
Message-ID: <144858.rc744318054@nixpkgs.nixlore.dev>
In-Reply-To: <144858.patch.ae79ba4c128a@nixpkgs.nixlore.dev>
References: <144858@nixpkgs.nixlore.dev> <144858.patch.ae79ba4c128a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144858#discussion_r744318054
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/openafs/1.8/module.nix b/pkgs/servers/openafs/1.8/module.nix
> @@ -56,6 +56,6 @@ in stdenv.mkDerivation {
>      license = licenses.ipl10;
>      platforms = platforms.linux;
>      maintainers = with maintainers; [ maggesi spacefrogg ];
> -    broken = versionOlder kernel.version "3.18" || kernel.isHardened;
> +    broken = versionOlder kernel.version "3.18" || kernel.kernelAtLeast "5.15" || kernel.isHardened;

There’s already a PR ready to fix this, approved by the maintainer: #144323.
