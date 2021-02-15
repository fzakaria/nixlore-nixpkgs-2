From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zsjed: init at 0.3
Date: Mon, 15 Feb 2021 00:22:30 +0000
Message-ID: <112959.rc575889541@nixpkgs.nixlore.dev>
In-Reply-To: <112959.patch.5c7ce3a67979@nixpkgs.nixlore.dev>
References: <112959@nixpkgs.nixlore.dev> <112959.patch.5c7ce3a67979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112959#discussion_r575889541
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/zsjed/default.nix b/pkgs/tools/misc/zsjed/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    cd "$dst"
> +    rm -rf "$tmp"
> +  '';
> +
> +  # can't reuse the Makefile 'install' target, as it assumes the wrong prefix
> +  installPhase = ''
> +    install -D -t $out/bin zsjed-collect zsjed-clear zsjed-spread zsjed-mkls
> +    wrapProgram $out/bin/zsjed-mkls --prefix PATH ":" "${lib.makeBinPath buildInputs}"

```suggestion
    wrapProgram $out/bin/zsjed-mkls --prefix PATH ":" "${lib.makeBinPath [ coreutils findutils gawk]}"
```
