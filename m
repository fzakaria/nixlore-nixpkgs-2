From: "Piturnah" <Piturnah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gex: 0.3.3 -> 0.3.8
Date: Sat, 17 Jun 2023 16:33:17 +0000
Message-ID: <237862.rc1233089789@nixpkgs.nixlore.dev>
In-Reply-To: <237862.rc1233082536@nixpkgs.nixlore.dev>
References: <237862@nixpkgs.nixlore.dev> <237862.rc1233082536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237862#discussion_r1233089789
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

I'm very new to NixOS so I'm not sure, having trouble even understanding the purpose of `nativeBuildInputs` vs `buildInputs`.

I based this on the inputs for [gitoxide](https://github.com/NixOS/nixpkgs/blob/nixos-23.05/pkgs/applications/version-management/gitoxide/default.nix) which also takes a dependency on openssl, and it allowed the derivation to build fine on my system.

How can I test if it needs to be also in `nativeBuildInputs` for other systems?
