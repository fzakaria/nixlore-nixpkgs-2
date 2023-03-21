From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive.bin.core: avoid unnecessary dependency on texlinks
Date: Tue, 21 Mar 2023 12:15:33 +0000
Message-ID: <222323.rc1143285009@nixpkgs.nixlore.dev>
In-Reply-To: <222323.patch.7965aef9c2f0@nixpkgs.nixlore.dev>
References: <222323@nixpkgs.nixlore.dev> <222323.patch.7965aef9c2f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222323#discussion_r1143285009
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
> @@ -121,8 +121,11 @@ core = stdenv.mkDerivation rec {
> [...]
>    # TODO: perhaps improve texmf.cnf search locations
> -  postInstall = /* links format -> engine will be regenerated in texlive.combine */ ''
> -    PATH="$out/bin:$PATH" ${buildPackages.texlive.bin.texlinks}/bin/texlinks --cnffile "$out/share/texmf-dist/web2c/fmtutil.cnf" --unlink "$out/bin"
> +  postInstall =
> +    /* links format -> engine will be regenerated in texlive.combine
> +       note: for unlinking, the texlinks patch is irrelevant, so we use
> +       the included texlinks.sh to avoid the dependency on bin.texlinks */ ''
> +    PATH="$out/bin:$PATH" sh ../texk/texlive/linked_scripts/texlive-extra/texlinks.sh --cnffile "$out/share/texmf-dist/web2c/fmtutil.cnf" --unlink "$out/bin"

Note: This undoes some patching done below, can't tell if that is still needed.
Should we remove `texlive.bin.texlinks`?
