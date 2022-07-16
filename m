From: "chriswarbo" <chriswarbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pre-commit: fix hook-tmpl patch
Date: Sat, 16 Jul 2022 18:12:47 +0000
Message-ID: <181299.c1186256457@nixpkgs.nixlore.dev>
In-Reply-To: <181299@nixpkgs.nixlore.dev>
References: <181299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181299#issuecomment-1186256457
X-GitHub-Login: chriswarbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > the installed hook won't be an platform-independent script anymore (probably ok)
>
> I don't see an issue with this either, no point in optimizing for the minority of cases where you copy an entire repo to a new system and don't want to reinstall the hooks.

Yeah, that's a pretty minor use-case, compared to e.g. doing a fresh `git clone`, which would also need the hooks re-installed. Such users can just run `pre-commit install` again, so it's not much of a burden.

> Side note, this is only because of the replaced references to Node and such, right? Since pre-commit is a Python script after all...

Sorry, I don't know how all the various pre-commit fetcher shenanigans is meant to work. The nice thing about the pre-commit-hooks.nix project is it generates a `.pre-commit-config.yaml` file with full Nix store paths for all the commands.

> pre-commit may be garbage collected

Hmm, that's a tricky one I hadn't thought of. I can think of a few approaches:

 - Use the git hooks as indirect GC roots. This would require them to be links to store paths, which would require invasive changes to pre-commit, which is probably not worth doing.
 - Let users/downstreams create such GC roots; for example via "persistent nix-shell environments". In the case of pre-commit.nix, it could use its generated `.pre-commit-config.yaml` files as GC roots (e.g. by referencing the pre-commit path in a comment)

Prepending to `$PATH` seems like a good idea, instead of trying to `exec` the exact path; since it allows falling-back to the current behaviour, which offers more flexibility for different workflows people may have (e.g. relying on pre-commit existing in their Nix profile, NixOS system, or provided by some other system, like apt-get on Linux or Homebrew on macOS).

I think prepending is better than appending, so that project-specific dependencies are preferred; e.g. hooks installed by `nix-shell --run 'pre-commit install'` should prefer the pre-commit version given by that project's `shell.nix`.
