From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvc: init at 1.6.2
Date: Fri, 08 Jul 2022 00:58:02 +0000
Message-ID: <180535.rc916378566@nixpkgs.nixlore.dev>
In-Reply-To: <180535.patch.22c2fef365d5@nixpkgs.nixlore.dev>
References: <180535@nixpkgs.nixlore.dev> <180535.patch.22c2fef365d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180535#discussion_r916378566
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/nvc/default.nix b/pkgs/applications/science/electronics/nvc/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  buildInputs = [
> +    llvm
> +    zlib
> +  ] ++ (if stdenv.isLinux then [
> +    elfutils
> +  ] else [
> +    libelf
> +  ]);

```suggestion
  ] 
  ++ [
    if stdenv.isLinux then elfutils else libelf
  ];
```
