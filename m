From: "Astavie" <Astavie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ols: init at nightly-2023-05-18
Date: Thu, 29 Jun 2023 14:20:24 +0000
Message-ID: <240134.rc1246690958@nixpkgs.nixlore.dev>
In-Reply-To: <240134.rc1246679573@nixpkgs.nixlore.dev>
References: <240134@nixpkgs.nixlore.dev> <240134.rc1246679573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240134#discussion_r1246690958
X-GitHub-Login: Astavie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ols/default.nix b/pkgs/development/tools/ols/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  ];
> +
> +  postPatch = ''
> +    patchShebangs build.sh
> +  '';
> +
> +  buildPhase = ''
> +    ./build.sh

it won't - you'd need to pass the `-microarch:native` flag to odin for that to happen:
https://github.com/odin-lang/Odin/blob/1ecb4aa9aaa7344fe03a5e253fe19d0ca6abedd3/src/main.cpp#L2177
