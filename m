From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] replay-io: init at 20220516-372662e7c79d-a9c63f38ea9b, replay-node-cli: init at 20220506-096c12cb47eb-a1d05f422dff
Date: Sat, 16 Apr 2022 08:06:00 +0000
Message-ID: <166813.rc851600921@nixpkgs.nixlore.dev>
In-Reply-To: <166813.patch.9668f99fa2d4@nixpkgs.nixlore.dev>
References: <166813@nixpkgs.nixlore.dev> <166813.patch.9668f99fa2d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166813#discussion_r851600921
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/replay-io/default.nix b/pkgs/development/tools/replay-io/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +        libX11
> +        libXdamage
> +        libXt
> +        libcxx
> +        openssl
> +    ];
> +    patchPhase = ''
> +        patchelf --set-interpreter ${stdenv.cc.bintools.dynamicLinker} ${binaryName}

Are you sure that's actually needed given that you're using `autoPatchelfHook`? If yes, please use `postPatch` rather than `patchPhase`, otherwise stuff like `patches = []` won't work anymore.
