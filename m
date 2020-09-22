From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubidump: init at unstable-2019-09-11
Date: Tue, 22 Sep 2020 16:00:08 +0000
Message-ID: <93057.rc492854499@nixpkgs.nixlore.dev>
In-Reply-To: <93057.patch.5f31ac17c5f8@nixpkgs.nixlore.dev>
References: <93057@nixpkgs.nixlore.dev> <93057.patch.5f31ac17c5f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93057#discussion_r492854499
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ubidump/default.nix b/pkgs/tools/filesystems/ubidump/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  patchPhase = ''
> +    sed -i '1s;^;#!${python3.interpreter}\n;' ubidump.py
> +    patchShebangs ubidump.py
> +  '';
> +
> +  installPhase = ''
> +    install -D -m755 ubidump.py $out/bin/ubidump.py

I'd scrap the `.py` extension and simply call the executable `ubidump`.
