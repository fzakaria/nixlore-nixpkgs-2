From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: refactor package builder in separate expression
Date: Sun, 06 Aug 2023 18:25:07 +0000
Message-ID: <247550.rc1285248893@nixpkgs.nixlore.dev>
In-Reply-To: <247550.rc1285247735@nixpkgs.nixlore.dev>
References: <247550@nixpkgs.nixlore.dev> <247550.rc1285247735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247550#discussion_r1285248893
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix b/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix
> @@ -0,0 +1,144 @@
> [...]
> +  # mirrors
> +, texliveMirrors
> +}:
> +
> +pname:
> +
> +{ revision
> +, version ? toString revision

It happens to be an integer in `tlpdb.nix` due to how it's generated. Possibly to shave some kB's? I don't know if there is a particular reason.
