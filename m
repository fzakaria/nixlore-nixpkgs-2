From: "patryk4815" <patryk4815@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qemu 6.2.0->7.0.0 causes colima to hard-crash M1 Macbook Pro
Date: Mon, 02 May 2022 17:26:45 +0000
Message-ID: <171283.c1115150159@nixpkgs.nixlore.dev>
In-Reply-To: <171283@nixpkgs.nixlore.dev>
References: <171283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171283#issuecomment-1115150159
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you can create overlay something like:
```
    pkgsOld = import (fetchTarball https://github.com/NixOS/nixpkgs/archive/9d733f3d4975fb3c516a2bf2bf1bc6f50781a553.tar.gz) { };
    pkgs = import (fetchTarball https://github.com/NixOS/nixpkgs/archive/master.tar.gz) {
        overlays = [
            (self: super: rec {
                qemu = pkgsOld.qemu;
            })
        ];
    };
```
