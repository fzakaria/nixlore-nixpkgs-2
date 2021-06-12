From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svtplay-dl: 3.7 -> 3.9.1
Date: Sat, 12 Jun 2021 16:20:32 +0000
Message-ID: <126538.rc650409138@nixpkgs.nixlore.dev>
In-Reply-To: <126538.patch.2c8bcb6937f1@nixpkgs.nixlore.dev>
References: <126538@nixpkgs.nixlore.dev> <126538.patch.2c8bcb6937f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126538#discussion_r650409138
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/svtplay-dl/default.nix b/pkgs/tools/misc/svtplay-dl/default.nix
> @@ -4,22 +4,23 @@
> [...]
> +    sha256 = "0b207l3dnkpixjhxzis77cfhwd5mjiwrmj8cngxpx2wl1i83xw54";
>    };
>  
>    pythonPaths = [ cryptography pyyaml requests ];
> -  buildInputs = [ python perl nose mock python-dateutil setuptools ] ++ pythonPaths;
> +  buildInputs = [ python perl mock python-dateutil setuptools ] ++ pythonPaths;
>    nativeBuildInputs = [ gitMinimal zip makeWrapper ];
> +  checkInputs = [ nose pytest ];

Can this use pytestCheckHook?
