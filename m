From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gex: 0.3.3 -> 0.3.8
Date: Sat, 17 Jun 2023 16:40:04 +0000
Message-ID: <237862.rc1233091145@nixpkgs.nixlore.dev>
In-Reply-To: <237862.rc1233082536@nixpkgs.nixlore.dev>
References: <237862@nixpkgs.nixlore.dev> <237862.rc1233082536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237862#discussion_r1233091145
X-GitHub-Login: drupol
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

A quick search on Google : https://discourse.nixos.org/t/use-buildinputs-or-nativebuildinputs-for-nix-shell/8464

Try to move openssl in nativebuildinputs and test your derivation to see if it works.
