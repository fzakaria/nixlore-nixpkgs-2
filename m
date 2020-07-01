From: "saulecabrera" <saulecabrera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] asls: init at 0.4.0
Date: Wed, 01 Jul 2020 17:30:34 +0000
Message-ID: <91133.rc448513927@nixpkgs.nixlore.dev>
In-Reply-To: <91133.rc448462147@nixpkgs.nixlore.dev>
References: <91133@nixpkgs.nixlore.dev> <91133.rc448462147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91133#discussion_r448513927
X-GitHub-Login: saulecabrera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/asls/default.nix b/pkgs/development/tools/misc/asls/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  nativeBuildInputs = [ makeWrapper ];
> +  buildInputs = [ erlangR22 ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp ./asls $out/bin/asls
> +    chmod +x $out/bin/asls
> +    wrapProgram $out/bin/asls --prefix PATH ":" ${erlangR22}/bin

You're totally right, having `erlangR22` as part of the `buildInputs` is enough.
