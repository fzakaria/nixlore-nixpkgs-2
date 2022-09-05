From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sageWithDoc: fix documentation index
Date: Mon, 05 Sep 2022 12:22:52 +0000
Message-ID: <189776.rc962849853@nixpkgs.nixlore.dev>
In-Reply-To: <189776.patch.13d2edaa42cf@nixpkgs.nixlore.dev>
References: <189776@nixpkgs.nixlore.dev> <189776.patch.13d2edaa42cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189776#discussion_r962849853
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/sage/patches/sphinx-fix-matplotlib-css-perms.patch b/pkgs/applications/science/math/sage/patches/sphinx-fix-matplotlib-css-perms.patch
> @@ -0,0 +1,21 @@
> [...]
> +         if not app.config.multidoc_first_pass:
> +             app.connect('env-updated', fetch_citation)
> + 
> ++            def fix_matplotlib_css_permissions(app: Sphinx, env):
> ++                css_file = os.path.join(app.builder.outdir, '_static', 'plot_directive.css')
> ++                try:
> ++                    os.chmod(css_file, 0o644)
> ++                except:

Note that the above `try`/`except` is just for future-proofing. All `os.chmod` calls introduced by my patch succeed as of Sage 9.6.
