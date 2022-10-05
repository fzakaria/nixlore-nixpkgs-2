From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_or-tools:_9.1_=E2=86=92_9.4?=
Date: Wed, 05 Oct 2022 19:54:36 +0000
Message-ID: <194337.rc988293490@nixpkgs.nixlore.dev>
In-Reply-To: <194337.rc987789429@nixpkgs.nixlore.dev>
References: <194337@nixpkgs.nixlore.dev> <194337.rc987789429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194337#discussion_r988293490
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/or-tools/default.nix b/pkgs/development/libraries/science/math/or-tools/default.nix
> @@ -1,109 +1,95 @@
> [...]
> +    python.pkgs.numpy
>    ];
> 
> +  doCheck = true;
> +
> +  installPhase = ''
> +    cmake . -DBUILD_EXAMPLES=OFF -DBUILD_PYTHON=OFF -DBUILD_SAMPLES=OFF
> +    cmake --install .

No, this is a configure step and an install step; no compiling happens here.

The reason for this extra configure step is to (a) prevent the installer from littering `$out/bin` with sample programs that only really function as tests, and (b) to disable the upstream installation of a zipped Python egg that can’t be imported with our Python setup.

(We can’t do this in the initial configure step because we still need to build these things.)
