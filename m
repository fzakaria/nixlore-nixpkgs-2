From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: refactor package builder in separate expression
Date: Tue, 08 Aug 2023 12:48:12 +0000
Message-ID: <247550.rc1287069006@nixpkgs.nixlore.dev>
In-Reply-To: <247550.rc1286294886@nixpkgs.nixlore.dev>
References: <247550@nixpkgs.nixlore.dev> <247550.rc1286294886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247550#discussion_r1287069006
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

@apfelkuchen6 I have done the above change after all. Now `buildTexLivePackage` depends only on the TeX Live binaries, so we can mimic the other languages: we should end up with `texlive` containing binaries and `buildTeXLivePackage`, and `texlivePackages` containing (the recursive) package set constructed from `tlpdb.nix` using `texlive.buildTeXLivePackage`.

Side effect, `fixed-hashes.nix` is some 10% smaller (compressed blob size is probably the same).
