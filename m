From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mat2: init at 0.12.0
Date: Fri, 12 Mar 2021 12:25:54 +0000
Message-ID: <116005.rc593135091@nixpkgs.nixlore.dev>
In-Reply-To: <116005.patch.c3cdab8fa03f@nixpkgs.nixlore.dev>
References: <116005@nixpkgs.nixlore.dev> <116005.patch.c3cdab8fa03f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116005#discussion_r593135091
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mat2/default.nix b/pkgs/development/python-modules/mat2/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +    ./executable-name.patch
> +    # hardcode path to mat2 executable
> +    ./tests.patch
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace dolphin/mat2.desktop \
> +      --replace "@mat2@" "$out/bin/mat2" \

I guess this can't be done using `placeholder "out"` within `substituteAll`?
