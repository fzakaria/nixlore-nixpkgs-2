From: "chriswarbo" <chriswarbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pre-commit: fix hook-tmpl patch
Date: Sat, 23 Jul 2022 14:59:46 +0000
Message-ID: <181299.c1193138771@nixpkgs.nixlore.dev>
In-Reply-To: <181299@nixpkgs.nixlore.dev>
References: <181299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181299#issuecomment-1193138771
X-GitHub-Login: chriswarbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if we prepend the pre-commit path, this would cause it to be preferred over whatever is currently in PATH, which would be the opposite of what you're describing, no?

@winterqt I think it's better to prefer the pre-commit which installed the hook, rather than whatever random thing happens to be in PATH later on (e.g. from /usr/bin, ~/.nix-profile, etc.). *Falling back* to the latter if the former gets GCed seems reasonable. Hence why I think it should be prepended. 

For context, here's the setup at my workplace (which works fine on Nixpkgs 21.09):

Each project has a `shell.nix` something like:

```nix
with import ./pinned-nixpkgs.nix;
mkShell {
  name = "my-project-env";
  buildInputs = [ pre-commit ];
  shellHook = "pre-commit install";
}
```

This way, developers can run `nix-shell` to install/update the pre-commit hooks in their checkout, without needing anything installed other than Nix. (We actually we use https://github.com/cachix/pre-commit-hooks.nix but the effect is similar)

Some of our developers might just-so-happen to have pre-commit installed, but others won't. Hence we need *some* reference to pre-commit in the generated hooks, since they may be run long after those nix-shell sessions are gone. Our developers also like to commit using IntelliJ, Emacs, etc. so we don't want to require committing from a nix-shell (e.g. doing `nix-shell --run 'git commit'`)
 
Since each project pins all of its dependencies, their nix-shells may use different versions of pre-commit. For consistency, committing to a project should run the version of pre-commit specified by that project; i.e. the version used to install the hooks via nix-shell. Hence we should be prepending the pre-commit package to the hook's PATH.
