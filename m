From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.nvidia_x11_production: 525.89.02 -> 525.105.17
Date: Sat, 01 Apr 2023 12:34:24 +0000
Message-ID: <223939.rc1155105577@nixpkgs.nixlore.dev>
In-Reply-To: <223939.rc1155105099@nixpkgs.nixlore.dev>
References: <223939@nixpkgs.nixlore.dev> <223939.rc1155105099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223939#discussion_r1155105577
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
> @@ -116,6 +117,7 @@ let
>        persistenced = mapNullable (hash: callPackage (import ./persistenced.nix self hash) { }) persistencedSha256;
>        inherit persistencedVersion settingsVersion;
>        compressFirmware = false;
> +      ibtSupport = args.ibtSupport or (lib.versionAtLeast version "530");

Reference for the `or` operator is here: https://nixos.org/manual/nix/stable/language/values.html#attribute-set
