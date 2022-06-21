From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add TensorRT packages
Date: Tue, 21 Jun 2022 09:48:52 +0000
Message-ID: <178397.rc902406745@nixpkgs.nixlore.dev>
In-Reply-To: <178397.patch.d70b4df686a7@nixpkgs.nixlore.dev>
References: <178397@nixpkgs.nixlore.dev> <178397.patch.d70b4df686a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178397#discussion_r902406745
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorrt/default.nix b/pkgs/development/python-modules/tensorrt/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    unzip
> +    autoPatchelfHook
> +  ];
> +
> +  preUnpack = ''
> +    mkdir -p dist
> +    tar --strip-components=2 -xf "$src" --directory=dist \
> +      "TensorRT-8.4.0.6/python/tensorrt-8.4.0.6-cp${pyVersion}-none-linux_x86_64.whl"

Don't hardcode version numbers
