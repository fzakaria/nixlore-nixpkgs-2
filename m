From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mepo: init at 0.2
Date: Thu, 13 Jan 2022 10:27:17 +0000
Message-ID: <154857.rc783825603@nixpkgs.nixlore.dev>
In-Reply-To: <154857.rc783778699@nixpkgs.nixlore.dev>
References: <154857@nixpkgs.nixlore.dev> <154857.rc783778699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154857#discussion_r783825603
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mepo/default.nix b/pkgs/applications/misc/mepo/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  nativeBuildInputs = [ pkg-config zig ];
> +
> +  buildInputs = [ curl SDL2 SDL2_image SDL2_ttf ];
> +
> +  buildPhase = ''
> +    export HOME=$TMPDIR
> +    zig build -Drelease-safe=true

> Maybe we should have `-Dcpu=baseline` here.

Agree, that's make sense.

> BTW, I don't fully understand why, but other Zig packages have HOME set in preBuild and `zig build` with `--prefix $out` in installPhase. Probably does not matter.

Yes, it's actually the same result. Other packages just build in `installPhase` instead of `buildPhase`.
