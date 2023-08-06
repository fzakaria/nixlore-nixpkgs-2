From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: refactor package builder in separate expression
Date: Sun, 06 Aug 2023 18:26:47 +0000
Message-ID: <247550.rc1285249027@nixpkgs.nixlore.dev>
In-Reply-To: <247550.rc1285247749@nixpkgs.nixlore.dev>
References: <247550@nixpkgs.nixlore.dev> <247550.rc1285247749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247550#discussion_r1285249027
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix b/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix
> @@ -0,0 +1,144 @@
> [...]
> +, texliveMirrors
> +}:
> +
> +pname:
> +
> +{ revision
> +, version ? toString revision
> +, sha512

It's guaranteed to be sha512 because it comes from `tlpdb.nix`. We can leave it as it is while `buildTeXLivePackage` is private.
