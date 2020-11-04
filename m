From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mlc: init at 3.9
Date: Wed, 04 Nov 2020 09:25:56 +0000
Message-ID: <102670.rc517203987@nixpkgs.nixlore.dev>
In-Reply-To: <102670.rc517015151@nixpkgs.nixlore.dev>
References: <102670@nixpkgs.nixlore.dev> <102670.rc517015151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102670#discussion_r517203987
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/mlc/default.nix b/pkgs/tools/system/mlc/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  nativeBuildInputs = [ patchelf ];
> +
> +  phases = [ "unpackPhase" "installPhase" "patchPhase" ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp mlc $out/bin/mlc
> +    chmod +x $out/bin/mlc

Done. I also removed the `mkdir $out/bin` since that's handled by `install` as well.
