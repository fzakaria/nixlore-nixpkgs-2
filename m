From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] efifs: init at 1.9
Date: Thu, 22 Dec 2022 13:54:12 +0000
Message-ID: <181598.rc1055483405@nixpkgs.nixlore.dev>
In-Reply-To: <181598.patch.a9be51701221@nixpkgs.nixlore.dev>
References: <181598@nixpkgs.nixlore.dev> <181598.patch.a9be51701221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181598#discussion_r1055483405
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/efifs/default.nix b/pkgs/tools/misc/efifs/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  postUnpack = ''
> +    echo "unpacking ${efifsSrc} to ${edk2.src.name}/EfiFsPkg"
> +    cp -r ${efifsSrc} ${edk2.src.name}/EfiFsPkg
> +  '';
> +
> +  preConfigure = ''
> +    (chmod -R u+w EfiFsPkg; cd EfiFsPkg/grub; patch -p1 < ../0001-GRUB-fixes.patch)
> +  '';

Why not in `postPatch`?
