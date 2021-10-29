From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sssd: 1.16.5 -> 2.6.0, fix broken build
Date: Fri, 29 Oct 2021 15:45:19 +0000
Message-ID: <143648.rc739342932@nixpkgs.nixlore.dev>
In-Reply-To: <143648.patch.676571688770@nixpkgs.nixlore.dev>
References: <143648@nixpkgs.nixlore.dev> <143648.patch.676571688770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143648#discussion_r739342932
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sssd/default.nix b/pkgs/os-specific/linux/sssd/default.nix
> @@ -12,26 +12,18 @@ let
> [...]
> -    # Fix collision with external nss symbol
> -    (fetchpatch {
> -      url = "https://github.com/SSSD/sssd/commit/fe9eeb51be06059721e873f77092b1e9ba08e6c1.patch";
> -      sha256 = "0b83b2w0rnvm26pg03a4lpmkmi7n3gqxg7lk751q61q79gnzrpz4";
> -    })
> -  ];
> +
> +  patchPhase = ''

Please use postPatch.
