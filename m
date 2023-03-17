From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: 2.1.15 -> 2.1.60
Date: Fri, 17 Mar 2023 11:47:17 +0000
Message-ID: <221229.rc1140131418@nixpkgs.nixlore.dev>
In-Reply-To: <221229.patch.9ce0e05e0905@nixpkgs.nixlore.dev>
References: <221229@nixpkgs.nixlore.dev> <221229.patch.9ce0e05e0905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221229#discussion_r1140131418
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
> @@ -1,199 +1,372 @@
> [...]
> +
> +    installPhase = ''
> +      mv node_modules $out
> +    '';
> +  };
> +
> +  # Mask ninja's setup hooks, we just want the binary, not the implicit 'ninja install'
> +  ninja-bin = buildEnv {

You can use `dontUseNinjaInstall = false;` instead.
See https://nixos.org/manual/nixpkgs/unstable/#ninja
