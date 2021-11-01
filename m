From: "ursi" <ursi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z & nixos/programs.z: init at 1622481819
Date: Mon, 01 Nov 2021 17:22:16 +0000
Message-ID: <143756.rc740390543@nixpkgs.nixlore.dev>
In-Reply-To: <143756.rc739877246@nixpkgs.nixlore.dev>
References: <143756@nixpkgs.nixlore.dev> <143756.rc739877246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143756#discussion_r740390543
X-GitHub-Login: ursi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/z/default.nix b/pkgs/tools/misc/z/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +      installPhase =
> +        ''
> +        mkdir -p $out/share/man/man1
> +        cp z.1 $out/share/man/man1
> +        cp z.sh $out
> +        # ^ for use in the module
> +        '';

Well it's not an executable, that's the thing. It's a file that is sourced in a shell init script. I'm only putting it in the derivation so the module can get a hold of it easily.
