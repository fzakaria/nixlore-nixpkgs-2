From: "Piturnah" <Piturnah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gex: 0.3.3 -> 0.3.8
Date: Sat, 17 Jun 2023 16:57:18 +0000
Message-ID: <237862.rc1233094782@nixpkgs.nixlore.dev>
In-Reply-To: <237862.rc1233082536@nixpkgs.nixlore.dev>
References: <237862@nixpkgs.nixlore.dev> <237862.rc1233082536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237862#discussion_r1233094782
X-GitHub-Login: Piturnah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gex/default.nix b/pkgs/applications/version-management/gex/default.nix
> @@ -1,21 +1,26 @@
> [...]
> +    hash = "sha256-pjyS0H25wdcexpzZ2vVzGTwDPzyvA9PDgzz81yLGTOY=";
>    };
>  
> -  cargoHash = "sha256-ZFrIlNysjlXI8n78N2Hkff6gAplipxSQXUWG8HJq8fs=";
> +  cargoHash = "sha256-+FwXm3QN9bt//dWqzkBzsGigyl1SSY4/P29QtV75V6M=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ openssl ];

I also found this page, and I don't think `openssl` is used at build time, unless linking against it counts.

I tried moving `openssl` to `nativeBuildInputs` and it now fails to build the derivation.

It works both with `openssl` in `buildInputs` only and with it in both, but as per my first point, I'm not sure that it's necessary for it to be present in both.
