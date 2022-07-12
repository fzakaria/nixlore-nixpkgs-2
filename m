From: "chriswarbo" <chriswarbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgs.pre-commit patches no longer refer to pre-commit binary
Date: Tue, 12 Jul 2022 14:32:13 +0000
Message-ID: <181235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181235
X-GitHub-Login: chriswarbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The `pkgs.pre-commit` package provides a command called `pre-commit`. Running `pre-commit install` in a git repo will create a script at `.git/hooks/pre-commit`, based on a template. The pre-commit project changed this template recently, which has broken some of the patches that Nixpkgs is applying.

In particular, the `preFixup` includes the following:
```bash
substituteInPlace $out/${python.sitePackages}/pre_commit/resources/hook-tmpl \
--subst-var-by pre-commit $out
```
This is altering the template to splice the `$out` path in place of the `@pre-commit@` sentinel, so that these `.git/hooks/pre-commit` scripts can invoke the `pre-commit` command via its absolute path. However, that sentinel no longer appears in that template file. Without this substitution, the scripts rely on `pre-commit` existing in `$PATH`. This is a problem for projects which provide it via `shell.nix`.

### Steps To Reproduce
In an empty folder, the following will initialise a git repo, install pre-commit into it, then (in a separate shell, without pre-commit available) attempt to run the resulting hook:
```bash
# Run 'pre-commit install' in a fresh git repo, using packages from Nixpkgs 22.05
$ nix-shell --pure -p '
(with import (builtins.fetchTarball {
  /* Nixpkgs 22.05 */
  url = "https://github.com/nixos/nixpkgs/archive/71d7a4c037dc4f3e98d5c4a81b941933cf5bf675.tar.gz";
  sha256 = "sha256-Ghh39+aS+pw5sTP/ZO8VIKE6sBhMadDaQZtf+3yu4Vc=";
}) {}; buildEnv { name = "pre-commit-env"; paths = [ git pre-commit ]; })' --run 'git init && pre-commit install'

  /nix/store/5zqshamka739nnybq37mj39c1yrv43pf-pre-commit-env.drv
building '/nix/store/5zqshamka739nnybq37mj39c1yrv43pf-pre-commit-env.drv'...
created 20 symlinks in user environment
hint: Using 'master' as the name for the initial branch. This default branch name
hint: is subject to change. To configure the initial branch name to use in all
hint: of your new repositories, which will suppress this warning, call:
hint: 
hint: 	git config --global init.defaultBranch <name>
hint: 
hint: Names commonly chosen instead of 'master' are 'main', 'trunk' and
hint: 'development'. The just-created branch can be renamed via this command:
hint: 
hint: 	git branch -m <name>
Initialized empty Git repository in /Users/chrisw/DeleteMe/.git/
pre-commit installed at .git/hooks/pre-commit

# In a pure shell, with only git (i.e. no pre-commit in our PATH), attempt to run the generated pre-commit script
$ nix-shell --pure -p git --run '.git/hooks/pre-commit'
`pre-commit` not found.  Did you forget to activate your virtualenv?
```
### Expected behavior
The generated .git/hooks/pre-commit script should invoke the pre-commit command successfully, by referencing its exact store path. Here's what happens when I switch the above to use Nixpkgs 21.11:
```bash
nix-shell --pure -p '
(with import (builtins.fetchTarball {
  /* Nixpkgs 21.11 */
  url = "https://github.com/nixos/nixpkgs/archive/4d051c3e6dd4a9b653f36731ce00b09c58b6cee1.tar.gz";
  sha256 = "sha256-lSlP8/lnz1nnJ27CC/AgR0eZX+8ShG+uQ2Y6ZUCFZcE=";
}) {}; buildEnv { name = "pre-commit-env"; paths = [ git pre-commit ]; })' --run 'git init && pre-commit install'
this derivation will be built:
  /nix/store/hvj7ignp52lrb34iz373nm174r4slg8l-pre-commit-env.drv
building '/nix/store/hvj7ignp52lrb34iz373nm174r4slg8l-pre-commit-env.drv'...
created 20 symlinks in user environment
hint: Using 'master' as the name for the initial branch. This default branch name
hint: is subject to change. To configure the initial branch name to use in all
hint: of your new repositories, which will suppress this warning, call:
hint: 
hint: 	git config --global init.defaultBranch <name>
hint: 
hint: Names commonly chosen instead of 'master' are 'main', 'trunk' and
hint: 'development'. The just-created branch can be renamed via this command:
hint: 
hint: 	git branch -m <name>
Initialized empty Git repository in /Users/chrisw/DeleteMe/pre-commit-test/.git/
pre-commit installed at .git/hooks/pre-commit

$ nix-shell --pure -p git --run '.git/hooks/pre-commit'
No .pre-commit-config.yaml file was found
- To temporarily silence this, run `PRE_COMMIT_ALLOW_NO_CONFIG=1 git ...`
- To permanently silence this, install pre-commit with the --allow-missing-config option
- To uninstall pre-commit run `pre-commit uninstall`
```
Those last messages indicate that pre-commit is being found and executed; it's just complaining that our empty repo has no config file ;)

### Additional context

I use pre-commit via the pre-commit-hooks.nix project, which provides a `shellHook` for nix-shell that runs `pre-commit install`, similar to the example above. It looks like someone's already encountered this problem over there https://github.com/cachix/pre-commit-hooks.nix/issues/140

One workaround for this dependency on `$PATH` is to only commit to a repo by running `git commit` inside a nix-shell. Personally, I prefer using magit in Emacs, and my colleagues use git via IntelliJ IDEA, and we usually have multiple projects open with different pinned dependencies (which makes it awkward to keep changing `$PATH`).

I *think* the fix might be as simple as adding `export PATH="@pre-commit@/bin:$PATH"` to the existing template patch. I may try this if I get some time (I'm currently just pinning the version from Nixpkgs 21.11)

### Notify maintainers

@borisbabic

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.4.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.6.0`
 - channels(chrisw): `"darwin, nixpkgs-21.11pre297902.e8597594274"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/2jnzpprppad1rg8y0f15a3kx726b0ibx-repo2111-src`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/181235
