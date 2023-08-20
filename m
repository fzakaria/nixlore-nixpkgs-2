From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashprint: init at 5.6.1
Date: Sun, 20 Aug 2023 17:04:17 +0000
Message-ID: <241474.rc1299407460@nixpkgs.nixlore.dev>
In-Reply-To: <241474.patch.8d2ae710d83a@nixpkgs.nixlore.dev>
References: <241474@nixpkgs.nixlore.dev> <241474.patch.8d2ae710d83a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241474#discussion_r1299407460
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/flashprint/default.nix b/pkgs/applications/misc/flashprint/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ autoPatchelfHook dpkg wrapQtAppsHook ];
> +  buildInputs = [ glibc gcc-unwrapped libGLU qtbase ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    dpkg -x $src $out

If `dpkg` is in `nativeBuildInputs`, the .deb file will automatically be unpacked to `./`, no need to do it manually.
So it would be enough to do `mv usr/* $out`

(Though you could override the default unwrapping if you have a custom `unpackPhase`)
