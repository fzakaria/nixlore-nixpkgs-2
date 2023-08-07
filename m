From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: refactor package builder in separate expression
Date: Mon, 07 Aug 2023 19:17:30 +0000
Message-ID: <247550.rc1286294886@nixpkgs.nixlore.dev>
In-Reply-To: <247550.patch.a69d70d6bc4d@nixpkgs.nixlore.dev>
References: <247550@nixpkgs.nixlore.dev> <247550.patch.a69d70d6bc4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247550#discussion_r1286294886
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix b/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix
> @@ -0,0 +1,141 @@
> [...]
> +
> +  # TeX Live prerequisites
> +, texliveBinaries
> +, texliveFixedHashes
> +, texliveMirrors
> +}:
> +
> +{ pname

@apfelkuchen6 I am trying to make `buildTeXLivePackage` more idiomatic, so I pulled `pname` into the attribute set, with negligible impact on performance I hope.

I believe we should also move fixed hashes and mirrors down into the attribute set somehow, but that's more complicated and may require improvements to `fixed-hashes.nix` – I'd rather do this later, to keep the review easy.
