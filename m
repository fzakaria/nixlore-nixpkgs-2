From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] New hook: sphinxHook to build documentation into different formats/outputs
Date: Sun, 29 Aug 2021 22:55:18 +0000
Message-ID: <136100.rc698082847@nixpkgs.nixlore.dev>
In-Reply-To: <136100.rc698082771@nixpkgs.nixlore.dev>
References: <136100@nixpkgs.nixlore.dev> <136100.rc698082771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136100#discussion_r698082847
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -132,6 +132,21 @@ with pkgs;
> [...]
> +    let opts = {
> +          name = "sphinx-hook";
> +          deps = [
> +            findutils
> +            python3.pkgs.sphinx
> +            texinfo
> +            # This is necessary to generate pdf.
> +            texlive.combined.scheme-full

Afaik even `scheme-small` comes with pdflatex.
