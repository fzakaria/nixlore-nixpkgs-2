From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beam-book: init at 0.0.14.fix
Date: Sun, 04 Jul 2021 02:10:31 +0000
Message-ID: <129176.rc663433678@nixpkgs.nixlore.dev>
In-Reply-To: <129176.rc663429061@nixpkgs.nixlore.dev>
References: <129176@nixpkgs.nixlore.dev> <129176.rc663429061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129176#discussion_r663433678
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/beam-book/default.nix b/pkgs/tools/misc/beam-book/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +  doCheck = false;
> +
> +  installPhase = ''
> +    mkdir -p $out
> +    mkdir -p $pdf
> +    cp -r site/* $out/
> +    cp -r beam-book.pdf $pdf/
> +    ln -s -T "$pdf/beam-book.pdf" "$out/beam-book.pdf"

3 things:
1. I wanted to separate website (HTML) and PDF output so that they would not confuse each other.
2. Installing the PDF to `$out` would amount to removing the `$pdf` output.
3. I did not make that deep directory structure, because no binaries are output. Just a website (HTML) and a PDF.
