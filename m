From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntfs3g: 2021.8.22 -> 2022.5.17
Date: Tue, 07 Jun 2022 16:40:52 +0000
Message-ID: <174736.rc891474331@nixpkgs.nixlore.dev>
In-Reply-To: <174736.patch.58d2ebb2831f@nixpkgs.nixlore.dev>
References: <174736@nixpkgs.nixlore.dev> <174736.patch.58d2ebb2831f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174736#discussion_r891474331
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ntfs-3g/default.nix b/pkgs/tools/filesystems/ntfs-3g/default.nix
> @@ -1,30 +1,34 @@
> [...]
>  
> -  src = fetchurl {
> -    url = "https://tuxera.com/opensource/ntfs-3g_ntfsprogs-${version}.tgz";
> -    sha256 = "55b883aa05d94b2ec746ef3966cb41e66bed6db99f22ddd41d1b8b94bb202efb";
> -  };
> +  # Note: libgcrypt is listed here non-optionally because its m4 macros are
> +  # being used in ntfs-3g's configure.ac.
> +  nativeBuildInputs = [ autoreconfHook libgcrypt pkg-config ];

Only style: normally we would write nativeBuildInputs before buildInputs
