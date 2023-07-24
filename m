From: "9p4" <9p4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mission-center: init at 0.2.5
Date: Mon, 24 Jul 2023 19:24:24 +0000
Message-ID: <244632.rc1272661636@nixpkgs.nixlore.dev>
In-Reply-To: <244632.patch.fc8f6d7fdd4d@nixpkgs.nixlore.dev>
References: <244632@nixpkgs.nixlore.dev> <244632.patch.fc8f6d7fdd4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244632#discussion_r1272661636
X-GitHub-Login: 9p4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mission-center/default.nix b/pkgs/applications/misc/mission-center/default.nix
> @@ -0,0 +1,124 @@
> [...]
> +    cd ./subprojects/nvtop-src
> +    mkdir -p include/libdrm
> +    for patchfile in $(ls ../packagefiles/nvtop*.patch); do
> +      patch -p1 < $patchfile
> +    done
> +    cd ../..
> +    patchShebangs data/hwdb/generate_hwdb.py
> +    sed -i 's|cmd.arg("dmidecode")|cmd.arg("${dmidecode}/bin/dmidecode")|g' src/sys_info_v2/mem_info.rs

I think that the better solution for this package would be to wrap it instead. I added this line just to get the package working, not because it's the best solution.
