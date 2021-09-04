From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: procs: shell completions are generated incorrectly
Date: Sat, 04 Sep 2021 06:29:29 +0000
Message-ID: <136656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136656
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The `procs` package generates its completions with
```
  postInstall = ''
    for shell in bash fish zsh; do
      $out/bin/procs --completion $shell > procs.$shell
      installShellCompletion procs.$shell
    done
  '';
```
However, `procs --completion $shell` writes file directly (`procs.fish`, `procs.bash`, or `_procs`) and prints a message saying it generated the completions. The net result here is this code actually causes the installed `procs.fish` and `procs.bash` files to mix the "completion file is generated" string into the generated file, and the installed `_procs` (zsh) file to consist entirely of "completion file is generated: ./_procs".

### Steps To Reproduce
```console
[user@system:~]$ cat $(nix-build --no-out-link '<nixpkgs>' -A procs)/share/zsh/site-functions/_procs
completion file is generated: ./_procs
[user@system:~]$ cat $(nix-build --no-out-link '<nixpkgs>' -A procs)/share/fish/vendor_completions.d/procs.fish
completion file is generated: ./procs.fish
" -s W -l watch-interval -d 'Watch mode with custom interval'
complete -c procs -n "__fish_use_subcommand" -s i -l insert -d 'Insert column to slot'
complete -c procs -n "__fish_use_subcommand" -l only -d 'Specified column only'
…
```
Trying to use the completions fails as well.

### Expected behavior
The completion files should be correct.

### Notify maintainers
@dalance @Br1ght0ne

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.6.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.3.15`
 - channels(lily): `"darwin, home-manager"`
 - channels(root): `"nixpkgs-21.11pre312229.08ef0f28e3a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- procs
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/136656
