From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] loupe: init at unstable-2023-03-14
Date: Tue, 25 Apr 2023 05:59:30 +0000
Message-ID: <202692.rc1176038730@nixpkgs.nixlore.dev>
In-Reply-To: <202692.rc1175847468@nixpkgs.nixlore.dev>
References: <202692@nixpkgs.nixlore.dev> <202692.rc1175847468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202692#discussion_r1176038730
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/loupe/default.nix b/pkgs/applications/graphics/loupe/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +    rev = "889c818c14179e3f4755fb56f38d1af603e009cf";
> +    hash = "sha256-9FNUAypm2GAd8/deEbNhCV+eIEGxOBCzFyytKaK9dnw=";
> +  };
> +
> +  cargoDeps = rustPlatform.fetchCargoTarball {
> +    inherit (finalAttrs) src;
> +    hash = "sha256-tUi+y6raAhfG1bvUuSR/MRIax3OhExOBxn8gElLBRfI=";
> +  };

> `lockFile = finalAttrs.src + /Cargo.lock;`

This will use import-from-derivation, which is not allowed in Nixpkgs.
