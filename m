From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mftrace: init at 1.2.20
Date: Sun, 11 Apr 2021 11:27:24 +0000
Message-ID: <118660.rc611173553@nixpkgs.nixlore.dev>
In-Reply-To: <118660.rc611143026@nixpkgs.nixlore.dev>
References: <118660@nixpkgs.nixlore.dev> <118660.rc611143026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118660#discussion_r611173553
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/mftrace/default.nix b/pkgs/tools/typesetting/tex/mftrace/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  buildInputs = [ fontforge potrace ];
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/mftrace --prefix PATH : ${lib.makeBinPath buildInputs}
> +  '';
> +
> +  passthru.tlType = "bin";

I don't see what `texlive.combine` brings over the standard PATH combination mechanizm. This works fine:
```
nix-shell -I nixpkgs=`pwd`/nixpkgs -p mftrace -p texlive.combined.scheme-small --pure --run "mftrace cmr10"
```
But, of course, if you we can keep `tlType` if you want to run it another way.
