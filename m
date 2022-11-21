From: "pbar1" <pbar1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sapling: init at 0.1.20221118-210929-cfbb68aa
Date: Mon, 21 Nov 2022 00:03:44 +0000
Message-ID: <201798.rc1027379150@nixpkgs.nixlore.dev>
In-Reply-To: <201798.rc1027231600@nixpkgs.nixlore.dev>
References: <201798@nixpkgs.nixlore.dev> <201798.rc1027231600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201798#discussion_r1027379150
X-GitHub-Login: pbar1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sapling/default.nix b/pkgs/applications/version-management/sapling/default.nix
> @@ -0,0 +1,166 @@
> [...]
> +      ln -s ${decorator} decorator-5.0.9-py3-none-any.whl
> +      ln -s ${pickleshare} pickleshare-0.7.5-py2.py3-none-any.whl
> +      ln -s ${Pygments} Pygments-2.9.0-py3-none-any.whl
> +      ln -s ${traitlets} traitlets-4.3.3-py2.py3-none-any.whl
> +      ln -s ${six} six-1.16.0-py2.py3-none-any.whl
> +      ln -s ${ipython_genutils} ipython_genutils-0.2.0-py2.py3-none-any.whl
> +      ln -s ${ipdb} ipdb-0.13.9.tar.gz
> +      ln -s ${Cython} Cython-0.29.26.tar.gz )

It probably depends; some versions could be compatible, some could be incompatible. Presumably the versions are pinned because of [version constraints on what has been vendored in FB infra][1]. I can't speak to the Python stuff as much, but an example is in the Rust deps; they use `clap` v2, whereas that package's upstream is on v3 which is breaking, and the [reason was such (internal version constraints)][2].

The weird thing is that all of these assets are downloaded imperatively in archive form, and then processed by the setup script. Usings Nixpkgs versions of these packages IMO would be quite the uphill battle, as (I think?) they'd need to be rearchived into a form the `setup.py` script is expecting, and more substantial change to `setup.py` would need to also happen to rip out the `curl` calls and processing. This wouldn't buy us much over generating `deps.nix`, and also have the cost of possibly introducing bugs related to dependency mismatch. With this PR's method, the binary should be the same as the one created by upstream.

[1]: https://github.com/facebook/sapling/blob/main/eden/scm/setup.py#L410-L424
[2]: https://news.ycombinator.com/item?id=33619406
