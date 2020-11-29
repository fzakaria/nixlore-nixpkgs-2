From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] r2mod_cli: init at 1.0.5
Date: Sun, 29 Nov 2020 20:39:03 +0000
Message-ID: <105391.rc532262982@nixpkgs.nixlore.dev>
In-Reply-To: <105391.patch.ba5e56f3e6bf@nixpkgs.nixlore.dev>
References: <105391@nixpkgs.nixlore.dev> <105391.patch.ba5e56f3e6bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105391#discussion_r532262982
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/r2mod_cli/default.nix b/pkgs/games/r2mod_cli/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p "$out/bin"
> +    mkdir -p "$out/share/bash-completion/completions"
> +    mkdir -p "$out/share/zsh/site-functions"
> +    install -m 755 "$src/r2mod" "$out/bin/r2mod"
> +    install -m 644 "$src/completions/bash/r2mod.sh" "$out/share/bash-completion/completions/r2mod"
> +    install -m 644 "$src/completions/zsh/_r2mod" "$out/share/zsh/site-functions/_r2mod"

You can combine all of those with `install -D`, which creates the missing directories
