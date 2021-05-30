From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] btrfs-progs: build from source, not release tarball
Date: Sun, 30 May 2021 17:17:35 +0000
Message-ID: <124974.rc642104387@nixpkgs.nixlore.dev>
In-Reply-To: <124974.patch.5604558e8c6d@nixpkgs.nixlore.dev>
References: <124974@nixpkgs.nixlore.dev> <124974.patch.5604558e8c6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124974#discussion_r642104387
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/btrfs-progs/default.nix b/pkgs/tools/filesystems/btrfs-progs/default.nix
> @@ -1,29 +1,57 @@
> [...]
>  
> -  # gcc bug with -O1 on ARM with gcc 4.8
> -  # This should be fine on all platforms so apply universally
> -  postPatch = "sed -i s/-O1/-O2/ configure";
> +  preConfigure = ''
> +    patchShebangs autogen.sh
> +    sh autogen.sh
> +  '';

Can we simplify this with autoreconfHook?
