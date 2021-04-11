From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mftrace: init at 1.2.20
Date: Sun, 11 Apr 2021 13:55:10 +0000
Message-ID: <118660.rc611192344@nixpkgs.nixlore.dev>
In-Reply-To: <118660.rc611143026@nixpkgs.nixlore.dev>
References: <118660@nixpkgs.nixlore.dev> <118660.rc611143026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118660#discussion_r611192344
X-GitHub-Login: xworld21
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

Thanks! I suppose I am to blame – I start from collection-basic, not scheme-small, and get dependency errors quite regularly.

Given that `combine` is not your standard `buildEnv`, something I only understood a few days ago, I will add a warning that `texlive.combine { mftrace ... }` is an experimental usage (at least until #118745 is fixed, and depending on how the fix looks like).
