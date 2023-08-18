From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.qpsolvers: init at 3.4.0
Date: Fri, 18 Aug 2023 15:46:47 +0000
Message-ID: <244532.rc1298603978@nixpkgs.nixlore.dev>
In-Reply-To: <244532.patch.d80bf9ad96ca@nixpkgs.nixlore.dev>
References: <244532@nixpkgs.nixlore.dev> <244532.patch.d80bf9ad96ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244532#discussion_r1298603978
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/daqp/default.nix b/pkgs/development/python-modules/daqp/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "daqp" ];
> +
> +  postPatch = ''
> +    sed -i 's|../../../daqp|../..|' setup.py
> +    sed -i 's|if src_path and os.path.exists(src_path):|if False:|' setup.py
> +  '';

To make it easier to understand source code changes, could you please move `postPatch` right after `src`?
