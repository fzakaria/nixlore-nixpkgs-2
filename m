From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] colorless: init at 109
Date: Mon, 16 Jan 2023 08:15:55 +0000
Message-ID: <210866.rc1070941614@nixpkgs.nixlore.dev>
In-Reply-To: <210866.patch.c98d09461e37@nixpkgs.nixlore.dev>
References: <210866@nixpkgs.nixlore.dev> <210866.patch.c98d09461e37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210866#discussion_r1070941614
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/colorless/default.nix b/pkgs/tools/misc/colorless/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  preInstall = ''
> +    mkdir -p $out/bin $out/share/man/man1
> +  '';
> +
> +  postInstall = ''
> +    mkdir -p $out/share/doc/colorless
> +    install -Dm644 -t $out/share/doc/colorless LICENSE README.md
> +  '';

Is there some reason this isn't part of the package's `make install` process?
