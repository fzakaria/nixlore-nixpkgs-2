From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mepo: init at 0.2
Date: Thu, 13 Jan 2022 09:30:15 +0000
Message-ID: <154857.rc783778699@nixpkgs.nixlore.dev>
In-Reply-To: <154857.patch.b1c6a1d42bfd@nixpkgs.nixlore.dev>
References: <154857@nixpkgs.nixlore.dev> <154857.patch.b1c6a1d42bfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154857#discussion_r783778699
X-GitHub-Login: McSinyx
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

Maybe we should have `-Dcpu=baseline` here.

BTW, I don't fully understand why, but other Zig packages have HOME set in preBuild and `zig build` with `--prefix $out` in installPhase.  Probably does not matter.
