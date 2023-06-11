From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catdvi: init at 0.14
Date: Sun, 11 Jun 2023 20:40:08 +0000
Message-ID: <236518.rc1225921105@nixpkgs.nixlore.dev>
In-Reply-To: <236518.patch.b5de8f0cee98@nixpkgs.nixlore.dev>
References: <236518@nixpkgs.nixlore.dev> <236518.patch.b5de8f0cee98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236518#discussion_r1225921105
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/catdvi/default.nix b/pkgs/tools/typesetting/tex/catdvi/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +, texlive
> +, buildPackages
> +}:
> +
> +let
> +  buildPlatformTools = [ "pse2unic" "adobe2h" ];
> +  tex = texlive.combine {
> +    inherit (texlive) collection-fontsrecommended;

This is not documented (yet?), but we should discourage using texlive as a build input (i.e. runtime/host dependency) unless there is a very good reason.

In this case, `collection-fontsrecommended` is a big dependency – a user may only need fewer fonts – but it is also not comprehensive, as DVIs may refer to other fonts. As a general rule, TeX Live should rather be provided by the user at runtime.

If catdvi uses `kpsewhich`, then you can simply remove `tex`, and it will work. If it uses kpathsea the C library, uhm, then maybe this should have `tlType = "bin"` and be passed to `texlive.combine` so that it gets wrapped with the desired `TEXMFCNF` – I don't believe there is another good solution. See the package `mftrace`.
