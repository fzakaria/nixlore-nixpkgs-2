From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] systemd-boot-builder.py: fix crash, clean up code
Date: Fri, 25 Feb 2022 15:17:56 +0000
Message-ID: <156798.rc814854040@nixpkgs.nixlore.dev>
In-Reply-To: <156798.patch.1316910b761f@nixpkgs.nixlore.dev>
References: <156798@nixpkgs.nixlore.dev> <156798.patch.1316910b761f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156798#discussion_r814854040
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -1,42 +1,36 @@
> [...]
> -from typing import Tuple, List, Optional
>  
> -SystemIdentifier = Tuple[Optional[str], int, Optional[str]]
> +import os
> +from shutil import copyfile
> +from ctypes import CDLL
>  
> +syncfs = CDLL("libc.so.6").syncfs

how is libc.so.6 found? Should we hardcode a path?
