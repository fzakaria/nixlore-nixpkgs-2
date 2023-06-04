From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minimal-bootstrap.stage0-posix: support x86_64-linux
Date: Sun, 04 Jun 2023 17:18:20 +0000
Message-ID: <232329.rc1216929318@nixpkgs.nixlore.dev>
In-Reply-To: <232329.rc1216925537@nixpkgs.nixlore.dev>
References: <232329@nixpkgs.nixlore.dev> <232329.rc1216925537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232329#discussion_r1216929318
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/mes/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/mes/default.nix
> @@ -222,7 +222,6 @@ let
>      mkdir -p ''${out}/bin
>  
>      ${srcPost.bin}/bin/mes-m2 -e main ${srcPost.bin}/bin/mescc.scm -- \
> -      --base-address 0x08048000 \

Apparently not? I left it out and it seems to compile fine. Other uses of `mes-m2` also seem to use it optionally and I couldn't see a consistent pattern. It would be more convenient to not have to use it and leave the lookup table internal to `stage0-posix` but that's just a selfish wish :p
