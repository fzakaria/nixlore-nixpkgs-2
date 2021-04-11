From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mftrace: init at 1.2.20
Date: Sun, 11 Apr 2021 07:09:10 +0000
Message-ID: <118660.rc611143026@nixpkgs.nixlore.dev>
In-Reply-To: <118660.patch.69fefe9d376d@nixpkgs.nixlore.dev>
References: <118660@nixpkgs.nixlore.dev> <118660.patch.69fefe9d376d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118660#discussion_r611143026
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

mftrace doesn't provide any texmf files, so I don't see why would you want to embed it into texlive. It should be perfectly functional as a standalone program.
