From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gammy: init at 0.9.58
Date: Mon, 13 Jul 2020 01:12:40 +0000
Message-ID: <93029.rc453389187@nixpkgs.nixlore.dev>
In-Reply-To: <93029.patch.c3d8b83bc0b1@nixpkgs.nixlore.dev>
References: <93029@nixpkgs.nixlore.dev> <93029.patch.c3d8b83bc0b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93029#discussion_r453389187
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gammy/default.nix b/pkgs/tools/misc/gammy/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ qmake wrapQtAppsHook ];
> +
> +  buildInputs = [ libXxf86vm ];
> +
> +  installPhase = ''
> +    install gammy -Dt $out/bin/

When overriding `installPhase`, you should also provide `runHook preInstall` and `runHook postInstall`.

If you are up to it, you could also make a pull request against the project to make the [installation path in the project build file](https://github.com/Fushko/gammy/blob/65fbbb203d4d9b196325ef2fefc23294e944bd8f/Gammy.pro#L58) configurable like here: https://github.com/corrados/jamulus/pull/247/files
