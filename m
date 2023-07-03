From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimix-cursor-theme: init at 2020-02-24
Date: Mon, 03 Jul 2023 20:53:33 +0000
Message-ID: <241054.rc1251275093@nixpkgs.nixlore.dev>
In-Reply-To: <241054.patch.ee4d4f601361@nixpkgs.nixlore.dev>
References: <241054@nixpkgs.nixlore.dev> <241054.patch.ee4d4f601361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241054#discussion_r1251275093
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/vimix-cursor-theme/default.nix b/pkgs/data/icons/vimix-cursor-theme/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    rev = version;
> +    sha256 = "sha256-TfcDer85+UOtDMJVZJQr81dDy4ekjYgEvH1RE1IHMi4=";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/share/icons/Vimix{,-white}-cursors
> +    cp -r dist/{cursors,index.theme} $out/share/icons/Vimix-cursors
> +    cp -r dist-white/{cursors,index.theme} $out/share/icons/Vimix-white-cursors

Add `runHook preInstall` before and `runHook postInstall` after.

Documentation: https://nixos.org/manual/nixpkgs/stable/#sec-stdenv-phases

Example: https://github.com/NixOS/nixpkgs/blob/0de86059128947b2438995450f2c2ca08cc783d5/pkgs/data/icons/phinger-cursors/default.nix#L14-L19
