From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.lsp-bridge: init at 20230309.554
Date: Fri, 10 Mar 2023 17:03:08 +0000
Message-ID: <219993.c1464102856@nixpkgs.nixlore.dev>
In-Reply-To: <219993@nixpkgs.nixlore.dev>
References: <219993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219993#issuecomment-1464102856
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, after trying out some different approaches I ended up settling on using `melpaBuild` to generate the packages. There are some other manual packages that also do the same thing. So this should be good to go now!

It was kind of a pain to figure out how everything fit together without docs, but here's what I've gathered:

- `trivialBuild` doesn't build ELPAs, it just dumps files into a load path and byte compiles them.
  Because of this, you won't have autoloads, and the package won't show up in `package-list-packages`. I don't see you'd want this in the context of a package manager like Nix. Maybe it could be used to nixify config files? I think it should be phased out for packages though (and maybe even renamed to `configBuild`?).

- `elpaBuild` doesn't actually build ELPAs, it only "installs" them.
  I think it'd make sense to extend this to support building ELPAs from source, but allow you to set `doUnpack = false` if you already know that `$src` is an ELPA.

- `melpaBuild` is the only builder that actually _builds_ ELPAs from a source repo (using [melpa's package-build tools](https://github.com/melpa/package-build)).
  It's mainly designed for MELPA packages and it's pretty clunky to use for manual packages. You need to specify a receipe that points to the src repo (even though Nix already handles fetching the source) and it silently skips the build step if you leave out the `commit` arg. I think if we expand `elpaBuild` to support actually _building_ ELPAs, we should update all manual packages to use `elpaBuild`, and only use `melpaBuild` for packages in the MELPA repo.
