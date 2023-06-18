From: "Piturnah" <Piturnah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gex: 0.3.3 -> 0.3.8
Date: Sun, 18 Jun 2023 17:16:22 +0000
Message-ID: <225549.rc1233343798@nixpkgs.nixlore.dev>
In-Reply-To: <225549.rc1233237568@nixpkgs.nixlore.dev>
References: <225549@nixpkgs.nixlore.dev> <225549.rc1233237568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225549#discussion_r1233343798
X-GitHub-Login: Piturnah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gex/default.nix b/pkgs/applications/version-management/gex/default.nix
> @@ -2,25 +2,32 @@
> [...]
>      rev = "v${version}";
> -    hash = "sha256-oUcQKpZqqb8wZDpdFfpxLpwdfQlokJE5bsoPwxh+JMM=";
> +    hash = "sha256-pjyS0H25wdcexpzZ2vVzGTwDPzyvA9PDgzz81yLGTOY=";
>    };
>  
> -  cargoHash = "sha256-ZFrIlNysjlXI8n78N2Hkff6gAplipxSQXUWG8HJq8fs=";
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ openssl libgit2_1_5 ];

I believe git is needed in nativeBuildInputs as it is shelled out to in the [build script](https://github.com/Piturnah/gex/blob/70d59626ae41e6cebb3eeb8b949d2e8ac8823f77/build.rs#LL8C21-L8C21)

**Edit**: Shouldn't be necessary as it's only for dev versions. My bad.
