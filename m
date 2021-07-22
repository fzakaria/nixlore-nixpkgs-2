From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Init bsnes hd
Date: Thu, 22 Jul 2021 11:40:35 +0000
Message-ID: <130166.rc674719693@nixpkgs.nixlore.dev>
In-Reply-To: <130166.patch.5ffb7c850046@nixpkgs.nixlore.dev>
References: <130166@nixpkgs.nixlore.dev> <130166.patch.5ffb7c850046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130166#discussion_r674719693
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/bsnes-hd/default.nix b/pkgs/misc/emulators/bsnes-hd/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    make -C bsnes install prefix=$out
> +    runHook postInstall
> +  '';

Please use installFlags instead.
