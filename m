From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] New hook: sphinxHook to build documentation into different formats/outputs
Date: Mon, 30 Aug 2021 23:13:50 +0000
Message-ID: <136100.rc698868759@nixpkgs.nixlore.dev>
In-Reply-To: <136100.rc698082771@nixpkgs.nixlore.dev>
References: <136100@nixpkgs.nixlore.dev> <136100.rc698082771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136100#discussion_r698868759
X-GitHub-Login: KAction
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

Yep. It also needs latexmk, cmap and tg-something (don't recall name of the package). I spent probably hour trying to cherry-pick right subset of packages, but eventually gave up and put schema-full.
