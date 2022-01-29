From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flask-{wtf,admin} fixes
Date: Sat, 29 Jan 2022 02:33:47 +0000
Message-ID: <156188.rc794986817@nixpkgs.nixlore.dev>
In-Reply-To: <156188.rc790328423@nixpkgs.nixlore.dev>
References: <156188@nixpkgs.nixlore.dev> <156188.rc790328423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156188#discussion_r794986817
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-admin/default.nix b/pkgs/development/python-modules/flask-admin/default.nix
> @@ -22,9 +23,16 @@
> [...]
> +  wtforms2 = wtforms.overridePythonAttrs (old: rec {
> +    version = "2.3.3";
> +    src = old.src.override {
> +      inherit version;
> +      sha256 = "81195de0ac94fbc8368abbaf9197b88c4f3ffd6c2719b5bf5fc9da744f3d829c";
> +    };
> +    doCheck = false;
> +  });

> > I'm not sure what an "empty" package means.
> 
> A package that contains no files. That happens when pip installs a package to `$out` which is already in the environment and then nothing happens except that `$out` is created and some directories and that ends up being the package.

Well that's unfortunate as a failure case, but is a much more extraordinary case that isn't relevant here - plus could easily be guarded against if it were a real concern. A package that accidentally depends on itself if it weren't overridden would cause infinite recursion on evaluation, no? A situation where that is narrowly avoided due to a stray override seems like it would be an incredibly exceptional one. You'd also hope installtests would catch it, but .-.

> > of course once flask-admin is properly updated then this override would be obviously unneeded and removed.
> 
> Lets be real, there is a high chance someone will forget.

Sorry, I want to say I highly doubt your statement here, as it would be immediately obvious to anyone looking at the file to update it. Perhaps not to newcomers, though? and then if github doesn't show it in the diff... though, you could apply that as an argument to reject literally any change in nixpkgs, so it doesn't feel very useful?

> > I'm not really aware of python version overrides being uncommon practice in nixpkgs
> 
> We nuked most of them from the tree a few months ago so except pytest there should be almost none.

Gotcha, well it sucks that this was apparently done without any alternatives proposed. Is any of this policy documented somewhere?
(but really, the fact that nixpkgs allows merges to break any package is honestly the real problem here, unfortunately)
