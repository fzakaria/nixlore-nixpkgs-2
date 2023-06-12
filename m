From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lact: init at 0.4.3
Date: Mon, 12 Jun 2023 23:51:41 +0000
Message-ID: <237430.rc1227349403@nixpkgs.nixlore.dev>
In-Reply-To: <237430.rc1227342911@nixpkgs.nixlore.dev>
References: <237430@nixpkgs.nixlore.dev> <237430.rc1227342911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237430#discussion_r1227349403
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/lact/default.nix b/pkgs/tools/system/lact/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +      --replace ExecStart={lact,$out/bin/lact}
> +
> +    substituteInPlace res/io.github.lact-linux.desktop \
> +      --replace Exec={lact,$out/bin/lact}
> +
> +    pushd $cargoDepsCopy/pciid-parser
> +    oldHash=$(sha256sum src/lib.rs | cut -d " " -f 1)
> +    sed 's|@hwdata@|${hwdata}|g' < ${./pci-ids.patch} | patch -p1

not using `patches` because it doesn't work in this case with `pushd` and the hash changes
not using `substituteAll` because this is shorter and also #237216
